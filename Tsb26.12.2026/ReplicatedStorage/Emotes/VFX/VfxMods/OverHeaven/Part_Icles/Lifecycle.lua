-- ModuleScript: Lifecycle
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Lifecycle

-- Decompiled with Potassium's decompiler.

local Selection = game:GetService("Selection");
local RunService = game:GetService("RunService");
local u1 = RunService:IsStudio();
local success = pcall(function() -- Line: 11
    -- upvalues: Selection (copy)
    return Selection:Get();
end);
local u2 = RunService:IsClient() and RunService.PreRender or RunService.Heartbeat;
local TypeRegistry = require(script.Parent.TypeRegistry);
local Particles = require(script.Parent.Particles);
local Events = require(script.Parent.Events);
local EvenCycle = require(script.Parent.EvenCycle);
local EngineAttr = require(script.Parent.EngineAttr);
local Log = require(script.Parent.Log);
local DecalLayers = require(script.Parent.DecalLayers);
local MeshFrames = require(script.Parent.MeshFrames);

return function(u3) -- Line: 25
    -- upvalues: DecalLayers (copy), MeshFrames (copy), EngineAttr (copy), TypeRegistry (copy), EvenCycle (copy), Particles (copy), success (copy), Log (copy), Events (copy), u2 (copy), u1 (copy), Selection (copy)
    local function cancelAnimation(p4, p5) -- Line: 28
        -- upvalues: DecalLayers (ref), MeshFrames (ref)
        local u6 = p4.ActiveAnimates[p5];

        if not u6 then
            return;
        end;

        if (u6.Type == "Beam" or (u6.Type == "Highlight" or u6.Type == "TrailEmitter")) and (u6.VisualPart and u6.VisualPart.Parent) then
            local u7 = u6.BeamSnapshot or (u6.HighlightSnapshot or u6.TrailEmitterSnapshot);

            if u7 then
                pcall(function() -- Line: 38
                    -- upvalues: u7 (copy), u6 (copy)
                    for i, v in pairs(u7) do
                        u6.VisualPart[i] = v;
                    end;
                end);
            end;

            u6.VisualPart.Enabled = false;
        end;

        if u6.InitialAnchorCF and (u6.VisualPart and u6.VisualPart.Parent) then
            if u6.Type == "Model" then
                u6.VisualPart:PivotTo(u6.InitialAnchorCF);

                if u6.InitialScale then
                    pcall(function() -- Line: 48
                        -- upvalues: u6 (copy)
                        u6.VisualPart:ScaleTo(u6.InitialScale);
                    end);
                end;
            elseif u6.Type ~= "Beam" then
                u6.VisualPart.CFrame = u6.InitialAnchorCF;
            end;
        end;

        if (u6.Type == "Part" or u6.Type == "Attachment") and (u6.VisualPart and u6.VisualPart.Parent) then
            DecalLayers.restore(u6);
            MeshFrames.restore(u6);
            pcall(function() -- Line: 58
                -- upvalues: u6 (copy)
                u6.VisualPart.Transparency = 1;
                local v8 = u6.HasDecal and u6.VisualPart:FindFirstChildOfClass("Decal");

                if v8 then
                    v8.Transparency = 1;
                end;
            end);
        end;

        if (u6.Type == "Screen" or (u6.Type == "ImageLabel" or (u6.Type == "Lightning" or (u6.Type == "Rocks" or u6.Type == "Rope")))) and u6.VisualPart then
            pcall(function() -- Line: 68
                -- upvalues: u6 (copy)
                u6.VisualPart:Destroy();
            end);

            if u6._impactDisk then
                pcall(function() -- Line: 69
                    -- upvalues: u6 (copy)
                    u6._impactDisk:Destroy();
                end);
            end;
        end;

        p4:_reclaimPData(u6);

        for i = #p4.ActiveEmits, 1, -1 do
            if p4.ActiveEmits[i] == u6 then
                local v9 = #p4.ActiveEmits;

                if i < v9 then
                    p4.ActiveEmits[i] = p4.ActiveEmits[v9];
                end;

                p4.ActiveEmits[v9] = nil;
                break;
            end;

            local _ = i;
        end;

        p4.ActiveAnimates[p5] = nil;
    end;

    function u3._cancelAnimation(p10, p11) -- Line: 85
        -- upvalues: cancelAnimation (copy)
        cancelAnimation(p10, p11);
    end;

    local function haltEmission(p12, p13, p14) -- Line: 92
        -- upvalues: u3 (copy), EngineAttr (ref), cancelAnimation (copy), TypeRegistry (ref), EvenCycle (ref), Particles (ref)
        if u3.ActiveLoops[p13] then
            task.cancel(u3.ActiveLoops[p13]);
            u3.ActiveLoops[p13] = nil;
        end;

        local v15 = u3.ActiveChainLoops[p13];

        if v15 then
            for _, v in ipairs(v15) do
                pcall(task.cancel, v);
            end;

            u3.ActiveChainLoops[p13] = nil;
        end;

        EngineAttr.write(p13, "AnimateLoop", false);
        local v16 = (p13:GetAttribute("_emitGen") or 0) + 1;
        EngineAttr.write(p13, "_emitGen", v16);

        if p14 then
            cancelAnimation(p12, p13);
        end;

        local Config = TypeRegistry.getConfig(p13);

        if Config then
            EngineAttr.write(Config, "Enabled", false);
        end;

        EngineAttr.write(p13, "_PartIclePlaying", nil);
        EvenCycle.clear(p12._evenCycleStore, p13:GetAttribute("_EvenCycleId") or p13);

        for _, descendant in ipairs(p13:GetDescendants()) do
            if descendant:GetAttribute("Transformed") then
                if p14 then
                    p12:Disable(descendant);
                else
                    p12:SoftDisable(descendant);
                end;
            elseif not TypeRegistry.isInsideRenderTemplate(descendant, p13) then
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                    if p14 then
                        Particles.CancelNative(descendant);
                    else
                        pcall(function() -- Line: 118
                            -- upvalues: descendant (copy)
                            descendant.Enabled = false;
                        end);
                    end;
                elseif descendant:IsA("Beam") or descendant:IsA("Highlight") then
                    pcall(function() -- Line: 120
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end);
                end;
            end;
        end;
    end;

    function u3.Disable(u17, u18) -- Line: 128
        -- upvalues: success (ref), haltEmission (copy), u3 (copy), EngineAttr (ref)
        if not u18 then
            return;
        end;

        if u17._inStep then
            u17._afterStep = u17._afterStep or {};
            table.insert(u17._afterStep, function() -- Line: 134
                -- upvalues: u17 (copy), u18 (copy)
                u17:Disable(u18);
            end);

            return;
        end;

        local v19 = success and (game:GetService("RunService"):IsEdit() and game:GetService("ChangeHistoryService")) or nil;

        if v19 then
            v19:SetWaypoint("Part-Icles: Before Disable");
        end;

        haltEmission(u17, u18, true);

        if u3._isReactor(u18) then
            u17:RestoreReactor(u18);
        end;

        local ActiveEmits = u17.ActiveEmits;

        for i = #ActiveEmits, 1, -1 do
            local v20 = ActiveEmits[i];
            local v21;

            if v20 and v20._sourceItem == u18 then
                if v20.VisualPart and v20.VisualPart.Parent then
                    u17:_releaseOrDestroy(v20, v20.VisualPart);
                end;

                u17:_reclaimPData(v20);

                if ActiveEmits[i] == v20 then
                    local v22 = #ActiveEmits;

                    if i < v22 then
                        ActiveEmits[i] = ActiveEmits[v22];
                    end;

                    ActiveEmits[v22] = nil;
                    v21 = i;
                else
                    v21 = i;
                end;
            else
                v21 = i;
            end;
        end;

        if u17._lingerByItem and u17._lingerByItem[u18] then
            for _, v in ipairs(u17._lingerByItem[u18]) do
                if v then
                    local u23 = false;
                    pcall(function() -- Line: 165
                        -- upvalues: u23 (ref), v (copy)
                        u23 = v:GetAttribute("_lingerCounted") == true;
                    end);

                    if u23 then
                        u17._lingerVisualCount = math.max(0, (u17._lingerVisualCount or 0) - 1);
                        EngineAttr.write(v, "_lingerCounted", nil);
                    end;

                    if v.Parent then
                        pcall(function() -- Line: 171
                            -- upvalues: v (copy)
                            v:Destroy();
                        end);
                    end;
                end;
            end;

            u17._lingerByItem[u18] = nil;
        end;

        if v19 then
            v19:SetWaypoint("Part-Icles: Disable");
        end;
    end;

    local function _hasTransformedAncestor(p24, p25) -- Line: 181
        local Parent = p24.Parent;

        while Parent and Parent ~= p25 do
            if Parent:GetAttribute("Transformed") then
                return true;
            end;

            Parent = Parent.Parent;
        end;

        return false;
    end;

    function u3.AbsoluteEnable(p26, u27, p28) -- Line: 196
        -- upvalues: EngineAttr (ref), TypeRegistry (ref), _hasTransformedAncestor (copy)
        if not u27 then
            return;
        end;

        if u27:GetAttribute("Transformed") then
            EngineAttr.write(u27, "_PartIclePlaying", true);
            local Config = TypeRegistry.getConfig(u27);

            if Config then
                EngineAttr.write(Config, "Enabled", true);
            end;

            p26:Enable(u27, nil, (1 / 0));

            return;
        end;

        if u27:IsA("ParticleEmitter") or (u27:IsA("Trail") or u27:IsA("Beam")) then
            if p28 then
                return;
            end;

            pcall(function() -- Line: 214
                -- upvalues: u27 (copy)
                u27.Enabled = true;
            end);

            return;
        end;

        local v29;

        if u27:IsA("BasePart") or u27:IsA("Attachment") then
            v29 = not p28;
        else
            v29 = u27:IsA("Model") and not p28;
        end;

        if v29 then
            for _, descendant in ipairs(u27:GetDescendants()) do
                if (descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam"))) and not (descendant:GetAttribute("Transformed") or _hasTransformedAncestor(descendant, u27)) then
                    pcall(function() -- Line: 223
                        -- upvalues: descendant (copy)
                        descendant.Enabled = true;
                    end);
                end;
            end;
        end;

        local v30 = v29 or p28;

        for _, child in u27:GetChildren() do
            if not (u27:IsA("BasePart") and (child:IsA("BasePart") and not child:GetAttribute("Transformed"))) then
                p26:AbsoluteEnable(child, v30);
            end;
        end;
    end;

    function u3.SoftDisable(p31, p32) -- Line: 239
        -- upvalues: success (ref), haltEmission (copy)
        if not p32 then
            return;
        end;

        local v33 = success and (game:GetService("RunService"):IsEdit() and game:GetService("ChangeHistoryService")) or nil;

        if v33 then
            v33:SetWaypoint("Part-Icles: Before Soft Disable");
        end;

        haltEmission(p31, p32, false);

        if v33 then
            v33:SetWaypoint("Part-Icles: Soft Disable");
        end;
    end;

    function u3.AbsoluteDisable(p34, u35, p36) -- Line: 252
        -- upvalues: _hasTransformedAncestor (copy)
        if not u35 then
            return;
        end;

        if u35:GetAttribute("Transformed") then
            p34:SoftDisable(u35);

            return;
        end;

        if u35:IsA("ParticleEmitter") or (u35:IsA("Trail") or u35:IsA("Beam")) then
            if p36 then
                return;
            end;

            pcall(function() -- Line: 260
                -- upvalues: u35 (copy)
                u35.Enabled = false;
            end);

            return;
        end;

        local v37;

        if u35:IsA("BasePart") or u35:IsA("Attachment") then
            v37 = not p36;
        else
            v37 = u35:IsA("Model") and not p36;
        end;

        if v37 then
            for _, descendant in ipairs(u35:GetDescendants()) do
                if (descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam"))) and not (descendant:GetAttribute("Transformed") or _hasTransformedAncestor(descendant, u35)) then
                    pcall(function() -- Line: 269
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end);
                end;
            end;
        end;

        local v38 = v37 or p36;

        for _, child in u35:GetChildren() do
            if not (u35:IsA("BasePart") and (child:IsA("BasePart") and not child:GetAttribute("Transformed"))) then
                p34:AbsoluteDisable(child, v38);
            end;
        end;
    end;

    function u3.EmitAnimate(p39, p40, p41, p42) -- Line: 283
        -- upvalues: u3 (copy), cancelAnimation (copy), Log (ref)
        p39:_warnIfNotActivated("EmitAnimate");

        if (p40:IsA("BlurEffect") or p40:IsA("BloomEffect") or (p40:IsA("ColorCorrectionEffect") or p40:IsA("Atmosphere") or (p40:IsA("ImageLabel") or u3._isLightning(p40)) or (u3._isCameraShake(p40) or u3._isRocks(p40) or (u3._isRope(p40) or u3._isDistortion(p40))))) and p39.ActiveAnimates[p40] then
            return;
        end;

        cancelAnimation(p39, p40);
        local v43 = p39.MAX_ACTIVE_PARTICLES or 1000;

        if v43 <= #p39.ActiveEmits + (p39._lingerVisualCount or 0) then
            local os_clock_ret = os.clock();

            if os_clock_ret - (p39._capWarnLastAt or 0) >= 1 then
                p39._capWarnLastAt = os_clock_ret;
                Log.warn(("[Part-Icles] active particle cap (%d) reached  -  new emits skipped (user Module code still runs)."):format(v43));
            end;

            return;
        end;

        if u3._isContainer(p40) then
            p39:EmitContainer(p40, p41, p42);

            return;
        end;

        if u3._isForce(p40) then
            p39:EmitForce(p40, p41, p42);

            return;
        end;

        if u3._isReactor(p40) then
            p39:EmitReactor(p40, p41, p42);

            return;
        end;

        if p40:IsA("Beam") then
            p39:EmitBeamAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("Trail") and p40:FindFirstChild("PartIcleProperties") then
            p39:EmitTrailAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("Highlight") then
            p39:EmitHighlightAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("Attachment") then
            p39:EmitAttachmentAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("Model") then
            p39:EmitModelAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("BlurEffect") then
            p39:EmitBlurAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("BloomEffect") then
            p39:EmitBloomAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("ColorCorrectionEffect") then
            p39:EmitColorCorrectionAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("Atmosphere") then
            p39:EmitAtmosphereAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("ImageLabel") then
            p39:EmitImageLabelAnimate(p40, p41, p42);

            return;
        end;

        if u3._isLightning(p40) then
            p39:EmitLightningAnimate(p40, p41, p42);

            return;
        end;

        if u3._isCameraShake(p40) then
            p39:EmitCameraShakeAnimate(p40, p41, p42);

            return;
        end;

        if u3._isRocks(p40) then
            p39:EmitRocksAnimate(p40, p41, p42);

            return;
        end;

        if u3._isRope(p40) then
            p39:EmitRopeAnimate(p40, p41, p42);

            return;
        end;

        if u3._isDistortion(p40) then
            p39:EmitDistortionAnimate(p40, p41, p42);

            return;
        end;

        if p40:IsA("BasePart") then
            p39:EmitPartAnimate(p40, p41, p42);
        end;
    end;

    function u3.EnableEmit(u44, u45, u46, u47) -- Line: 332
        -- upvalues: Particles (ref), EvenCycle (ref), EngineAttr (ref), TypeRegistry (ref), Events (ref)
        u44:_warnIfNotActivated("EnableEmit");
        local v48 = u45:GetAttribute("EmissionMode") or "Emit";
        local Attribute = u45:GetAttribute("EmitCount");
        local v49 = Attribute == nil and 1 or Attribute;
        local u50 = v49 <= 0 and (u47 and u47.EventDriven) and 1 or v49;
        local v51 = u45:GetAttribute("EmitDelay") or 0;
        local u52 = Particles.parseDuration(u45:GetAttribute("EmitDuration")) or 0;
        local v53;

        if u47 then
            v53 = u47.Overrides;
        else
            v53 = u47;
        end;

        if v53 then
            if v53.Count ~= nil then
                u50 = v53.Count;
            end;

            if v53.Delay ~= nil then
                v51 = v53.Delay;
            end;

            if v53.Duration ~= nil then
                u52 = Particles.parseDuration(v53.Duration) or 0;
            end;
        end;

        if v48 ~= "Animate" and (u50 <= 0 and u52 <= 0) then
            return;
        end;

        local u54;

        if u47 then
            u54 = u47.ChainCtx ~= nil;
        else
            u54 = u47;
        end;

        local u55;

        if u47 then
            u55 = u47._parentAlive ~= nil;
        else
            u55 = u47;
        end;

        local u56;

        if u47 == nil or u47._playToken == nil then
            u56 = false;
        else
            u56 = v48 ~= "Animate";
        end;

        local u57 = u54 or (u55 or (u56 or u52 <= 0));

        if not (u54 or u55) then
            EvenCycle.ensureIds(u45);
        end;

        local u58;

        if u57 then
            u58 = nil;
        else
            u58 = (u45:GetAttribute("_emitGen") or 0) + 1;
            EngineAttr.write(u45, "_emitGen", u58);
        end;

        local u59 = u44._engineGen or 0;

        local function genStillCurrent() -- Line: 374
            -- upvalues: u44 (copy), u59 (copy), u45 (copy), u57 (copy), u58 (ref), u47 (copy)
            if u44.Connection == nil then
                return false;
            end;

            if (u44._engineGen or 0) ~= u59 then
                return false;
            end;

            if not u45.Parent then
                return false;
            end;

            if not u57 and (u45:GetAttribute("_emitGen") or 0) ~= u58 then
                return false;
            end;

            if u47 and (u47._parentAlive and not u47._parentAlive[1]) then
                return false;
            end;

            return not (u47 and (u47._playToken and u47._playToken.Alive == false));
        end;

        if v48 == "Animate" then
            local function doAnimate() -- Line: 389
                -- upvalues: genStillCurrent (copy), u52 (ref), EngineAttr (ref), u45 (copy), u44 (copy), u59 (copy), u57 (copy), u58 (ref), u46 (copy), u47 (copy)
                if not genStillCurrent() then
                    return;
                end;

                if u52 > 0 then
                    EngineAttr.write(u45, "AnimateLoop", true);
                    task.delay(u52, function() -- Line: 393
                        -- upvalues: u44 (ref), u59 (ref), u45 (ref), u57 (ref), u58 (ref), EngineAttr (ref)
                        if u44.Connection == nil or ((u44._engineGen or 0) ~= u59 or not u45.Parent) then
                            return;
                        end;

                        if not u57 and (u45:GetAttribute("_emitGen") or 0) ~= u58 then
                            return;
                        end;

                        if u45:GetAttribute("AnimateLoop") then
                            EngineAttr.write(u45, "AnimateLoop", false);
                        end;
                    end);
                end;

                u44:EmitAnimate(u45, u46, u47);
            end;

            if v51 > 0 then
                task.delay(v51, doAnimate);
            else
                doAnimate();
            end;

            return;
        end;

        local Config = TypeRegistry.getConfig(u45);

        local function doEmit() -- Line: 409
            -- upvalues: genStillCurrent (copy), EvenCycle (ref), Config (copy), u45 (copy), u44 (copy), u50 (ref), u46 (copy), Events (ref), u47 (copy), u52 (ref), u54 (copy), u55 (copy), u56 (copy), EngineAttr (ref)
            if not genStillCurrent() then
                return;
            end;

            local v60, v61 = EvenCycle.evenFlags(Config);
            local v62, v63, v64, v65;

            if v60 or v61 then
                local v66 = u45:GetAttribute("_EvenCycleId") or u45;
                local v67 = Config and Config:GetAttribute("Rate") or 10;
                v62, v63, v64, v65 = EvenCycle.advance(u44._evenCycleStore, v66, Config, v67, v60, v61);
            else
                v63 = 0;
                v64 = 1;
                v65 = 0;
                v62 = 1;
            end;

            for i = 1, u50 do
                u44:Emit(u45, u46, Events.withEvenOffset(u47, i, u50, v62, v63, v64, v65));
                local _ = i;
            end;

            if u52 > 0 then
                if u54 or (u55 or u56) then
                    u44:Enable(u45, u46, u52, u47);

                    return;
                end;

                EngineAttr.write(u45, "_PartIclePlaying", true);

                if Config then
                    EngineAttr.write(Config, "Enabled", true);
                end;

                u44:Enable(u45, u46, u52, u47);
                task.delay(u52, function() -- Line: 438
                    -- upvalues: genStillCurrent (ref), Config (ref), EngineAttr (ref), u45 (ref)
                    if not genStillCurrent() then
                        return;
                    end;

                    if Config and Config.Parent then
                        EngineAttr.write(Config, "Enabled", false);
                    end;

                    EngineAttr.write(u45, "_PartIclePlaying", nil);
                end);
            end;
        end;

        if v51 > 0 then
            task.delay(v51, doEmit);
        else
            doEmit();
        end;
    end;

    function u3.Enable(u68, u69, u70, p71, u72) -- Line: 452
        -- upvalues: EngineAttr (ref), TypeRegistry (ref), u3 (copy), u2 (ref), u1 (ref), success (ref), Selection (ref), EvenCycle (ref), Events (ref)
        u68:_warnIfNotActivated("Enable");
        local Data = u68:GetData(u69);

        if not Data then
            return;
        end;

        if (u69:GetAttribute("EmissionMode") or "Emit") == "Animate" then
            EngineAttr.write(u69, "AnimateLoop", true);
            u68:EmitAnimate(u69, u70, u72);

            return;
        end;

        local u73 = p71 or (1 / 0);
        local Config = TypeRegistry.getConfig(u69);
        local v74;

        if u72 then
            v74 = u72.ChainCtx ~= nil;
        else
            v74 = u72;
        end;

        local u75;

        if u72 then
            u75 = u72._parentAlive ~= nil;
        else
            u75 = u72;
        end;

        local u76;

        if u72 then
            u76 = u72._playToken;
        else
            u76 = u72;
        end;

        local u77 = u76 ~= nil;
        local u78 = v74 or (u75 or u77);
        local u79 = u68._engineGen or 0;

        local function loopBody() -- Line: 476
            -- upvalues: u69 (copy), u78 (copy), u68 (copy), u79 (copy), u75 (copy), u72 (copy), u77 (copy), u76 (copy), u3 (ref), u73 (copy), Data (copy), u2 (ref), u1 (ref), success (ref), Selection (ref), Config (copy), EvenCycle (ref), u70 (copy), Events (ref)
            local os_clock_ret = os.clock();
            local v80 = 0;
            local v81 = u69:GetAttribute("_EvenCycleId") or u69;

            while not (u78 and (u68._engineGen or 0) ~= u79 or (u75 and (u72._parentAlive and not u72._parentAlive[1]) or u77 and not u76.Alive)) do
                if not (u69 and u69.Parent) then
                    if not u78 then
                        u3.ActiveLoops[u69] = nil;

                        return;
                    end;

                    break;
                end;

                if u73 <= os.clock() - os_clock_ret then
                    if not u78 then
                        u3.ActiveLoops[u69] = nil;

                        return;
                    end;

                    break;
                end;

                if not (u78 or Data.CheckEnabled()) then
                    u3.ActiveLoops[u69] = nil;

                    return;
                end;

                local v82 = u2:Wait();

                if u78 and (u68._engineGen or 0) ~= u79 or (u75 and (u72._parentAlive and not u72._parentAlive[1]) or u77 and not u76.Alive) then
                    break;
                end;

                if u1 and (success and not (u3._focused or #Selection:Get() ~= 0 and (u3._unfocusedAt <= 0 or os.clock() - u3._unfocusedAt <= 600))) then
                    v80 = 0;
                else
                    local v83 = Config and Config:GetAttribute("Rate") or 10;

                    if u72 and u72._containerDrive then
                        v83 = v83 * u72._containerDrive.rate;
                    end;

                    if v83 <= 0 then
                        v80 = 0;
                    else
                        local v84 = 1 / v83;
                        v80 = v80 + v82;
                        local v85 = (Data.PosXEven or (Data.PosYEven or Data.PosZEven)) == true;
                        local v86 = (Data.RotXEven or (Data.RotYEven or Data.RotZEven)) == true;
                        local v87;

                        if u69:GetAttribute("EmitMode") == "Burst" then
                            local v88 = tonumber(u69:GetAttribute("EmitCount")) or 1;
                            v87 = math.max(v88, 1);
                        else
                            v87 = 1;
                        end;

                        while v84 <= v80 do
                            v80 = v80 - v84;

                            if v87 > 1 then
                                local v89, v90, v91, v92;

                                if v85 or v86 then
                                    v89, v90, v91, v92 = EvenCycle.advance(u68._evenCycleStore, v81, Config, v83, v85, v86);
                                else
                                    v90 = 0;
                                    v91 = 1;
                                    v92 = 0;
                                    v89 = 1;
                                end;

                                for i = 1, v87 do
                                    u68:Emit(u69, u70, Events.withEvenOffset(u72, i, v87, v89, v90, v91, v92));
                                    local _ = i;
                                end;
                            elseif v85 or v86 then
                                local v93, v94, v95, v96 = EvenCycle.advance(u68._evenCycleStore, v81, Config, v83, v85, v86);
                                u68:Emit(u69, u70, Events.withEvenOffset(u72, 1, 1, v93, v94, v95, v96));
                            else
                                u68:Emit(u69, u70, u72);
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if u78 then
            local task_spawn_ret = task.spawn(function() -- Line: 549
                -- upvalues: loopBody (copy), u3 (ref), u69 (copy)
                loopBody();
                local coroutine_running_ret = coroutine.running();
                local v97 = u3.ActiveChainLoops[u69];

                if not v97 then
                    return;
                end;

                for i = #v97, 1, -1 do
                    if v97[i] == coroutine_running_ret then
                        table.remove(v97, i);
                        break;
                    end;

                    local _ = i;
                end;

                if #v97 == 0 then
                    u3.ActiveChainLoops[u69] = nil;
                end;
            end);
            local v98 = u3.ActiveChainLoops[u69];

            if not v98 then
                v98 = {};
                u3.ActiveChainLoops[u69] = v98;
            end;

            table.insert(v98, task_spawn_ret);

            if u77 then
                table.insert(u76.Loops, task_spawn_ret);
            end;
        else
            if u3.ActiveLoops[u69] then
                task.cancel(u3.ActiveLoops[u69]);
            end;

            u3.ActiveLoops[u69] = task.spawn(loopBody);
        end;
    end;

    function u3._makeAliveCheck(u99) -- Line: 578
        local u100 = u99._engineGen or 0;

        return function() -- Line: 580
            -- upvalues: u99 (copy), u100 (copy)
            local v101;

            if u99.Connection == nil then
                v101 = false;
            else
                v101 = (u99._engineGen or 0) == u100;
            end;

            return v101;
        end;
    end;

    function u3._fireAnimateCycleRestartEvents(p102, p103) -- Line: 586
        -- upvalues: Events (ref)
        if p103.Events and p103.Events.OnHit then
            p103.LastHitCheckPos = Events.getWorldPosition(p103);
            p103.LastHitCheckTime = nil;
        end;

        if p103.Events and p103.Events.OnEmit then
            local v104 = Events.makePayload(p102, p103, "OnEmit", {
                EmitIndex = nil,
                ChainCtx = p103.EventChainCtx
            });
            Events.fire(p102, p103, "OnEmit", p103.EventChainCtx, v104);
        end;
    end;

    function u3._killParticle(p105, p106, p107) -- Line: 599
        -- upvalues: EngineAttr (ref), TypeRegistry (ref)
        p106._killedManually = true;
        p106._fireOnDeathOverride = (p107 or {}).fireOnDeath == true;
        p106._forceDead = true;
        p106.PartLife = 0;
        local u108 = p106.IsAnimate and p106._sourceItem;

        if u108 then
            pcall(function() -- Line: 608
                -- upvalues: EngineAttr (ref), u108 (copy), TypeRegistry (ref)
                EngineAttr.write(u108, "AnimateLoop", false);
                local Config = TypeRegistry.getConfig(u108);

                if Config then
                    EngineAttr.write(Config, "Enabled", false);
                end;
            end);
        end;
    end;
end;