-- ModuleScript: Container
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Container

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local Range = require(script.Parent.Range);
local Pool = require(script.Parent.Pool);
local NestedEmit = require(script.Parent.NestedEmit);
local Particles = require(script.Parent.Particles);
local VisualHost = require(script.Parent.VisualHost);
local TypeRegistry = require(script.Parent.TypeRegistry);
local script_Clock = require(script.Clock);
local script_Colors = require(script.Colors);
local script_Drive = require(script.Drive);

return function(u1) -- Line: 44
    -- upvalues: NestedEmit (copy), VisualHost (copy), script_Drive (copy), Pool (copy), script_Colors (copy), Graph (copy), Range (copy), TypeRegistry (copy), script_Clock (copy), Particles (copy)
    function u1._isContainer(p2) -- Line: 47
        local v3 = (p2:IsA("BasePart") or p2:IsA("Attachment")) and p2:GetAttribute("IsContainer") == true;

        return v3;
    end;

    local function basePartAncestor(p4) -- Line: 51
        local Parent = p4.Parent;

        while Parent do
            if Parent:IsA("BasePart") then
                return Parent;
            end;

            Parent = Parent.Parent;
        end;

        return nil;
    end;

    local function startFrame(p5, p6) -- Line: 64
        local v7 = nil;

        if p6 then
            if p6.EventOriginResolver then
                v7 = p6.EventOriginResolver();
            end;

            v7 = v7 or p6.EventOriginCF;
        end;

        if not v7 then
            return p5, true;
        end;

        if p6.UseFullOrigin then
            return v7, false;
        end;

        return CFrame.new(v7.Position) * p5.Rotation, false;
    end;

    local function hostAttachment(p8, p9, p10, p11, p12, p13) -- Line: 84
        -- upvalues: NestedEmit (ref), VisualHost (ref)
        local WorldCFrame = p9.WorldCFrame;
        local v14 = nil;

        if p13 then
            if p13.EventOriginResolver then
                v14 = p13.EventOriginResolver();
            end;

            v14 = v14 or p13.EventOriginCF;
        end;

        if v14 then
            if not p13.UseFullOrigin then
                v14 = CFrame.new(v14.Position) * WorldCFrame.Rotation;
            end;
        else
            v14 = WorldCFrame;
        end;

        local v15 = p11.EmitParent or NestedEmit.resolveCloneParent(p9, p12, p13);
        local v16 = nil;

        if not v15 then
            local Parent = p9.Parent;

            while true do
                if not Parent then
                    Parent = nil;
                    break;
                end;

                if Parent:IsA("BasePart") then
                    break;
                end;

                Parent = Parent.Parent;
            end;

            if Parent then
                v15 = VisualHost.acquireCarrier(Parent);
                v16 = v15;
            else
                v15 = VisualHost.worldCarrier();
            end;
        end;

        local CFrame_new_ret = CFrame.new();

        if v15:IsA("BasePart") then
            CFrame_new_ret = v15.CFrame;
        end;

        p10.CFrame = CFrame_new_ret:ToObjectSpace(v14);
        p10.Parent = v15;

        return v16;
    end;

    local function hostPart(p17, p18, p19, p20, p21, p22) -- Line: 107
        -- upvalues: NestedEmit (ref)
        local CFrame2 = p18.CFrame;
        local v23 = nil;

        if p22 then
            if p22.EventOriginResolver then
                v23 = p22.EventOriginResolver();
            end;

            v23 = v23 or p22.EventOriginCF;
        end;

        local v24;

        if v23 then
            if p22.UseFullOrigin then
                v24 = false;
            else
                v23 = CFrame.new(v23.Position) * CFrame2.Rotation;
                v24 = false;
            end;
        else
            v23 = CFrame2;
            v24 = true;
        end;

        p19.CFrame = v23;
        p19.Parent = p20.EmitParent or (NestedEmit.resolveCloneParent(p18, p21, p22) or p17:GetFolder());

        return v24;
    end;

    function u1.UpdateContainer(p25, p26, p27, p28) -- Line: 114
        -- upvalues: script_Drive (ref)
        local VisualPart = p26.VisualPart;

        if not (VisualPart and VisualPart.Parent) then
            return true;
        end;

        if p26._parentAlive and not p26._parentAlive[1] then
            return true;
        end;

        if p28 - p26.StartTime > 180 then
            return true;
        end;

        local v29 = (p26._tsOverride == nil or p28 >= (p26._tsOverrideUntil or 0)) and 1 or p26._tsOverride;
        local _effectiveElapsed = p26._effectiveElapsed;

        if not p26._timeFrozen then
            _effectiveElapsed = math.clamp(_effectiveElapsed + p27 * v29, 0, p26.LifeTime);
            p26._effectiveElapsed = _effectiveElapsed;
        end;

        local _followItem = p26._followItem;

        if _followItem and _followItem.Parent then
            VisualPart.CFrame = _followItem.CFrame;
        end;

        if p26._drives then
            script_Drive.step(p26, _effectiveElapsed);
        end;

        return p26.LifeTime <= _effectiveElapsed;
    end;

    function u1._adoptIntoContainer(p30, p31, p32) -- Line: 144
        -- upvalues: script_Drive (ref)
        if p32 then
            p32 = p32._containerDrive;
        end;

        if p32 then
            script_Drive.adopt(p32, p31);
        end;
    end;

    function u1.EmitContainer(p33, p34, p35, p36) -- Line: 151
        -- upvalues: Pool (ref), script_Drive (ref), script_Colors (ref), Graph (ref), Range (ref), TypeRegistry (ref), script_Clock (ref), hostAttachment (copy), NestedEmit (ref), u1 (copy), Particles (ref)
        if not (p34 and p34.Parent) then
            return;
        end;

        local EmitData = p33:GetEmitData(p34, p36);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v37 = Pool.acquireOrCopyBare(EmitData.RenderTemplate, "Container", false);
        v37.Archivable = false;

        for _, descendant in ipairs(v37:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        local v38 = script_Drive.collect(v37);
        local v39 = script_Drive.collectLines(v37);
        local v40 = script_Drive.activeGraphs(EmitData.DriveGraphs);
        local v41 = script_Drive.colorGraph(EmitData.DriveColor, EmitData.ColorMode);
        local v42;

        if v41 then
            v42 = script_Colors.referenceHue(v41);
        else
            v42 = nil;
        end;

        local v43 = {};

        for i, v in pairs(v40) do
            v43[i] = Graph.GenerateSeed(v);
        end;

        local v44 = {};

        for i, v in ipairs(v38) do
            v44[i] = v.timing;
        end;

        local v45 = Range.RandomValueFromRange(EmitData.Lifetime);
        local math_max_ret = math.max(v45, 0.001);
        local v47, u48 = script_Drive.collectCarried(EmitData.RenderTemplate, function(p46) -- Line: 183
            -- upvalues: TypeRegistry (ref)
            return TypeRegistry.read(p46, "Lifetime");
        end);
        local v49 = {};

        for i, v in ipairs(v47) do
            v49[i] = v.timing;
        end;

        local v50 = {};

        for i, v in ipairs(v39) do
            v50[i] = v.timing;
        end;

        local v51 = script_Clock.playLength(math_max_ret, v44, script_Drive.slowestTimescale(v38, v40));
        local v52 = script_Clock.playLength(math_max_ret, v50, script_Drive.lowestTimescale(v40));
        local math_max_ret2 = math.max(v51, v52, script_Clock.playLength(math_max_ret, v49, 1));
        local v53 = nil;
        local v54 = nil;

        if v37:IsA("Attachment") then
            v53 = hostAttachment(p33, p34, v37, EmitData, p35, p36);
        else
            local CFrame2 = p34.CFrame;
            local v55 = nil;

            if p36 then
                if p36.EventOriginResolver then
                    v55 = p36.EventOriginResolver();
                end;

                v55 = v55 or p36.EventOriginCF;
            end;

            local v56;

            if v55 then
                if p36.UseFullOrigin then
                    v56 = false;
                else
                    v55 = CFrame.new(v55.Position) * CFrame2.Rotation;
                    v56 = false;
                end;
            else
                v55 = CFrame2;
                v56 = true;
            end;

            v37.CFrame = v55;
            v37.Parent = EmitData.EmitParent or (NestedEmit.resolveCloneParent(p34, p35, p36) or p33:GetFolder());

            if v56 then
                v54 = p34;
            end;
        end;

        local u57 = {
            Type = "Container",
            TotalKeyFrames = 1,
            CurrentStep = -1,
            PartLife = 0,
            _effectiveElapsed = 0,
            _color = nil,
            _sampledPosition = nil,
            VisualPart = v37,
            _carrier = v53,
            Events = EmitData.Events,
            StartTime = os.clock(),
            LifeTime = math_max_ret2,
            Graphs = {},
            Seeds = v43,
            Mode = EmitData.Mode,
            ContainerLife = math_max_ret,
            Driven = v38,
            Lines = v39,
            Carried = v47,
            ActiveGraphs = v40,
            ColorGraph = v41,
            ColorMode = EmitData.ColorMode,
            ColorReference = v42,
            Skips = EmitData.DriveSkips
        };
        local v58;

        if next(v40) == nil and v41 == nil then
            v58 = false;
        else
            v58 = (#v38 > 0 or #v39 > 0) and true or #v47 > 0;
        end;

        u57._drives = v58;
        u57._values = {};
        u57._followItem = v54;
        u57._sourceItem = p34;

        for _, v in ipairs(v47) do
            v.play = u57;
        end;

        function u57._onReclaim() -- Line: 247
            -- upvalues: u57 (copy)
            u57._released = true;
        end;

        if p36 and (p36._parentAlive and not EmitData.EmitParent) then
            u57._parentAlive = p36._parentAlive;
        end;

        u1._seedTsOverride(u57, p34);

        if u57._drives then
            script_Drive.step(u57, 0);
        end;

        u57._nestedAlive = { true };
        p33:_registerEmit(u57, p36);
        local v59 = p33:_makeAliveCheck();

        for _, descendant in ipairs(v37:GetDescendants()) do
            Particles.EnableEmitSingle(descendant, v59);
        end;

        NestedEmit.walk(p33, EmitData.RenderTemplate, v37, u57._nestedAlive, p36, nil, function(p60, p61) -- Line: 274
            -- upvalues: u48 (copy)
            p61._containerDrive = u48[p60];
        end);
    end;
end;