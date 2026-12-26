-- ModuleScript: EmitModule
-- Path: ReplicatedStorage/Resources/EmitModule

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
game:GetService("ContentProvider");
local logger = require(script.mod.logger);
local utility = require(script.mod.utility);
local beam = require(script.effects.beam);
local spin = require(script.effects.spin);
local mesh = require(script.effects.mesh);
local bezier = require(script.effects.bezier);
local screen = require(script.effects.screen);
local particle = require(script.effects.particle);
local tween_property = require(script.effects.tween_property);
local shockwave_ring = require(script.effects.shockwave_ring);
local shockwave_line = require(script.effects.shockwave_line);
local shockwave_debris = require(script.effects.shockwave_debris);
local Promise = require(script.pkg.Promise);
local u1 = script:FindFirstAncestorOfClass("Plugin");
local u2 = RunService:IsServer() or u1;
local u3 = {
    scope = {},
    setup = false,
    cullingEnabled = true
};
local u4 = false;

function u3.setCulling(p5: boolean) -- Line: 121
    -- upvalues: u3 (copy), u4 (ref)
    u3.cullingEnabled = p5 == true;
    u4 = u3.cullingEnabled;
end;

local function cullingActive() -- Line: 126
    -- upvalues: u3 (copy), u4 (ref)
    if u3.cullingEnabled ~= true then
        return false;
    end;

    if shared.vfxDisableCulling == true then
        return false;
    end;

    if u4 then
        return true;
    end;

    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local v6;

    if LocalPlayer == nil then
        v6 = false;
    else
        v6 = LocalPlayer:GetAttribute("S_FastMode") == true and true or LocalPlayer:GetAttribute("S_PotatoMode") == true;
    end;

    return v6;
end;

local function canemit(p7, p8, p9) -- Line: 138
    -- upvalues: u2 (copy), cullingActive (copy), utility (copy)
    if u2 or not (cullingActive() and shared.cull) then
        return true;
    end;

    if (p7:GetAttribute("EmitDelay") or 0) > 0 then
        return true;
    end;

    if not p8 and (p7:GetAttribute("EmitDuration") or 0) > 0 then
        return true;
    end;

    local v10 = nil;
    local v11, v12;

    if p7:IsA("ParticleEmitter") then
        if p7.Enabled or (p7.LockedToPart or (p7.VelocityInheritance ~= 0 or p7.Drag < 0)) then
            return true;
        end;

        local Parent = p7.Parent;

        if not (Parent and (Parent:IsA("Attachment") or Parent:IsA("BasePart"))) then
            return true;
        end;

        v11 = Parent:IsA("Attachment") and Parent.WorldPosition or Parent.Position;
        local Max = p7.Lifetime.Max;
        local math_abs_ret = math.abs(p7.Speed.Min);
        local math_abs_ret2 = math.abs(p7.Speed.Max);
        local v13 = math.max(math_abs_ret, math_abs_ret2) * Max + p7.Acceleration.Magnitude * Max * Max * 0.5;

        if p7.WindAffectsDrag and p7.Drag > 0 then
            v13 = v13 + workspace.GlobalWind.Magnitude * Max;
        end;

        if Parent:IsA("BasePart") then
            v13 = v13 + Parent.Size.Magnitude * 0.5;
        end;

        local v14 = 0;

        for _, v in p7.Size.Keypoints do
            v14 = math.max(v14, v.Value + v.Envelope);
        end;

        v12 = v13 + (v14 + math.abs(p7.ZOffset));
    elseif utility.isMeshVFX(p7) then
        if p7:GetAttribute("SyncPosition") then
            return true;
        end;

        v10 = p7.Start;
        local End = p7.End;

        if v10:FindFirstChildOfClass("SpecialMesh") or End:FindFirstChildOfClass("SpecialMesh") then
            return true;
        end;

        local v15 = p7:FindFirstAncestorOfClass("Attachment");
        v11 = v15 and v15.WorldPosition or v10.Position;
        v12 = (End.Position - v10.Position).Magnitude + math.max(v10.Size.Magnitude, End.Size.Magnitude) * math.abs(p9 or 1);
    else
        if not p7:HasTag(utility.BEZIER_TAG) then
            return true;
        end;

        if p7:GetAttribute("SyncPosition") then
            return true;
        end;

        v10 = p7:FindFirstChildOfClass("Part");
        local Points = p7:FindFirstChild("Points");

        if not (v10 and (not v10:FindFirstChildOfClass("SpecialMesh") and Points)) then
            return true;
        end;

        local Parent = p7.Parent;

        if Parent then
            if not Parent:IsA("Attachment") then
                if not Parent:IsA("BasePart") then
                    Parent = p7;
                end;
            end;
        else
            Parent = p7;
        end;

        if not (Parent:IsA("Attachment") or Parent:IsA("BasePart")) then
            return true;
        end;

        v11 = Parent:IsA("Attachment") and Parent.WorldPosition or Parent.Position;
        local BezierPoints = utility.getBezierPoints(Points);
        local v16 = 0;

        for _, v in BezierPoints do
            local vector_magnitude_ret = vector.magnitude(v - BezierPoints[1]);
            v16 = math.max(v16, vector_magnitude_ret);
        end;

        local End = p7:FindFirstChild("End");

        if End and End:IsA("Attachment") then
            v16 = math.max(v16, (End.WorldPosition - v11).Magnitude);
            local T1 = End:FindFirstChild("T1");

            if T1 and T1:IsA("Attachment") then
                v16 = math.max(v16, (T1.WorldPosition - v11).Magnitude);
            end;
        end;

        if p7:GetAttribute("ProjectileEnabled") then
            local v17 = p7:GetAttribute("ProjectileLifetime") or NumberRange.new(1);
            local v18 = p7:GetAttribute("ProjectileSpeed") or 30;
            local math_abs_ret = math.abs(v18);

            if typeof(v17) == "NumberRange" then
                v17 = v17.Max or v17;
            end;

            v16 = v16 + math_abs_ret * v17;
        end;

        v12 = v16 + v10.Size.Magnitude;

        if Parent:IsA("BasePart") then
            v12 = v12 + Parent.Size.Magnitude * 0.5;
        end;
    end;

    if v10 then
        local Parent = p7.Parent;

        while Parent do
            if Parent:IsA("Model") then
                local Attribute = Parent:GetAttribute("SpinRotation");

                if not ((not Attribute or Attribute == Vector3.new(0, 0, 0)) and ((Parent:GetAttribute("Scale_Start") or 1) == 1 and ((Parent:GetAttribute("Scale_End") or 1) == 1 and not Parent:GetAttribute("SyncPosition")))) then
                    return true;
                end;
            end;

            Parent = Parent.Parent;
        end;

        for _, v in { "Part_CFrame_Curve", "Part_Size_Curve", "Easing_Curve" } do
            local Attribute = p7:GetAttribute(v);

            if Attribute and (Attribute ~= utility.default_bezier and Attribute ~= utility.linear_bezier) then
                return true;
            end;
        end;

        for _, descendant in v10:GetDescendants() do
            if not (descendant:IsA("Decal") or (descendant:IsA("Texture") or descendant:IsA("SurfaceAppearance"))) then
                return true;
            end;
        end;
    end;

    return shared.cull.work(v11, v12);
end;

local function assembleMeshVFX(p19: userdata, p20: table) -- Line: 212
    -- upvalues: u3 (copy), logger (copy), utility (copy)
    if not u3.setup then
        logger.error("API not initialized");
    end;

    local RanomId = utility.getRanomId();

    if not p19:IsA("Part") then
        local v21 = p19:Clone();
        v21.Archivable = false;
        v21.Locked = true;
        v21.Parent = workspace:FindFirstChild("Thrown") or workspace;
        game.Debris:AddItem(v21, 8);
        table.insert(p20, v21);

        return v21;
    end;

    local v22 = u3.caches.shared_part:get(RanomId);
    v22.CFrame = p19.CFrame;
    local v23 = v22._getReal();
    utility.copyProperties(p19, v23, utility.COPY_PART_PROPERTIES);
    utility.copyProperties(p19, v23, utility.COPY_EXTENDED_PART_PROPERTIES);
    local v24 = p19:Clone();

    for _, child in v24:GetChildren() do
        child.Parent = v23;
    end;

    v24:Destroy();
    table.insert(p20, function() -- Line: 236
        -- upvalues: u3 (ref), RanomId (copy)
        u3.caches.shared_part:free(RanomId);
    end);

    return v22;
end;

local table_create_ret = table.create(64);
local table_create_ret2 = table.create(64);
local u25 = false;
local coroutine_create_ret = coroutine.create(function() -- Line: 264
    -- upvalues: table_create_ret (copy), table_create_ret2 (copy), u25 (ref)
    while true do
        local v26 = #table_create_ret;
        local v27 = 0;

        for i = 1, v26 do
            local v28 = table_create_ret[i];
            local v29;

            if v28 and v28.Parent then
                v27 = v27 + 1;
                table_create_ret[v27] = v28;
                table_create_ret2[v27] = table_create_ret2[i];
                v29 = i;
            else
                v29 = i;
            end;
        end;

        for i = v27 + 1, v26 do
            table_create_ret[i] = nil;
            table_create_ret2[i] = nil;
            local _ = i;
        end;

        if v27 > 0 then
            pcall(workspace.BulkMoveTo, workspace, table_create_ret, table_create_ret2, Enum.BulkMoveMode.FireCFrameChanged);
        end;

        table.clear(table_create_ret);
        table.clear(table_create_ret2);
        u25 = false;
        coroutine.yield();
    end;
end);
local u30 = setmetatable({}, {
    __mode = "k"
});

local function makeAbstr(u31: userdata) -- Line: 296
    -- upvalues: u30 (copy), table_create_ret (copy), table_create_ret2 (copy), u25 (ref), coroutine_create_ret (copy)
    local v32 = u30[u31];

    if v32 then
        return v32;
    end;

    local v40 = setmetatable({
        _getReal = function() -- Line: 329, Name: _getReal
            -- upvalues: u31 (copy)
            return u31;
        end
    }, {
        __newindex = function(p33, p34, p35) -- Line: 302, Name: __newindex
            -- upvalues: table_create_ret (ref), u31 (copy), table_create_ret2 (ref), u25 (ref), coroutine_create_ret (ref)
            if p34 == "CFrame" then
                table.insert(table_create_ret, u31);
                table.insert(table_create_ret2, p35);

                if not u25 then
                    u25 = true;
                    task.defer(coroutine_create_ret);
                end;
            else
                u31[p34] = p35;
            end;
        end,

        __index = function(p36, p37) -- Line: 316, Name: __index
            -- upvalues: u31 (copy)
            local u38 = u31[p37];

            return typeof(u38) == "function" and function(p39, ...) -- Line: 320
                -- upvalues: u38 (copy), u31 (ref)
                return u38(u31, ...);
            end or u38;
        end
    });
    u30[u31] = v40;

    return v40;
end;

local function createPartCache(u41: userdata) -- Line: 337
    -- upvalues: makeAbstr (copy), u30 (copy)
    local u42 = {};

    return {
        get = function(p43, p44) -- Line: 342, Name: get
            -- upvalues: u42 (copy), makeAbstr (ref), u41 (copy)
            local v45 = u42[p44];

            if v45 then
                return makeAbstr(v45);
            end;

            local v46 = u41:Clone();
            v46.Archivable = false;
            v46.Parent = workspace:FindFirstChild("Thrown") or workspace;
            u42[p44] = v46;

            return makeAbstr(v46);
        end,

        free = function(p47, p48) -- Line: 357, Name: free
            -- upvalues: u42 (copy), u30 (ref)
            local v49 = u42[p48];

            if not v49 then
                return;
            end;

            u42[p48] = nil;
            u30[v49] = nil;
            v49:Destroy();
        end,

        destroy = function(p50) -- Line: 369, Name: destroy
            -- upvalues: u42 (copy), u30 (ref)
            for i, v in u42 do
                u30[v] = nil;
                v:Destroy();
                u42[i] = nil;
            end;
        end
    };
end;

function u3.init(p51: table?) -- Line: 380
    -- upvalues: u3 (copy), u2 (copy), utility (copy), logger (copy), RunService (copy), u1 (copy), createPartCache (copy), bezier (copy), shockwave_ring (copy), shockwave_line (copy), shockwave_debris (copy), CollectionService (copy), cullingActive (copy), canemit (copy), Promise (copy), mesh (copy), assembleMeshVFX (copy)
    if u3.setup then
        return;
    end;

    if u2 then
        task.spawn(function() -- Line: 386
            -- upvalues: utility (ref), logger (ref)
            local v52 = 0;

            while true do
                v52 = v52 + 1;
                local success, result = pcall(utility.setCollisionGroups, utility.COLLISION_GROUPS);

                if not success then
                    task.wait(v52);
                end;

                if success or v52 >= 5 then
                    if not success then
                        logger.warn((`couldn't register necessary collision groups after {v52} tries with the last error being: {result}`));
                    end;

                    return;
                end;
            end;
        end);
    end;

    u3.setup = true;

    if RunService:IsServer() and not u1 then
        return;
    end;

    shared.vfx = u3;
    local Part = Instance.new("Part");
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.Locked = true;
    Part.CollisionGroup = "ForgeMouseIgnore";
    local u53 = createPartCache(Part);
    u3.caches = {
        shared_part = u53
    };
    table.insert(u3.scope, function() -- Line: 439
        -- upvalues: u53 (ref)
        u53:destroy();
    end);
    bezier.init(u53);
    shockwave_ring.init(u53);
    shockwave_line.init(u53);
    shockwave_debris.init(u53);
    local u54 = {};
    local u55 = {};

    local function preload(p56: string) -- Line: 454
        -- upvalues: u54 (copy)
        if p56 == "" or u54[p56] then
            return;
        end;

        u54[p56] = true;
    end;

    local function loadTextures(u57: userdata) -- Line: 464
        -- upvalues: utility (ref), u54 (copy), u1 (ref), CollectionService (ref), u55 (copy)
        if u57:IsDescendantOf(workspace.Terrain) then
            return;
        end;

        if not utility.isMeshVFX(u57) then
            local v58 = {};

            local function refresh() -- Line: 521
                -- upvalues: u54 (ref), u57 (copy)
                local function check(p59: userdata) -- Line: 522
                    -- upvalues: u54 (ref)
                    if not p59:IsA("ParticleEmitter") then
                        return;
                    end;

                    local Texture = p59.Texture;

                    if Texture ~= "" then
                        if u54[Texture] then
                            return;
                        end;

                        u54[Texture] = true;
                    end;
                end;

                local v60 = u57;

                if v60:IsA("ParticleEmitter") then
                    local Texture = v60.Texture;

                    if Texture ~= "" and not u54[Texture] then
                        u54[Texture] = true;
                    end;
                end;

                for _, descendant in u57:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        local Texture = descendant.Texture;

                        if Texture ~= "" then
                            if not u54[Texture] then
                                u54[Texture] = true;
                            end;
                        end;
                    end;
                end;
            end;

            refresh();

            if u1 then
                local v61 = utility.reboundfn(1, refresh);
                table.insert(v58, u57.DescendantAdded:Connect(v61));
                table.insert(v58, u57.DescendantRemoving:Connect(v61));
            end;

            u55[u57] = v58;

            return;
        end;

        local Start = u57:FindFirstChild("Start");

        if not (Start and Start:IsA("BasePart")) then
            return;
        end;

        local v62 = {};

        local function v69() -- Line: 478
            -- upvalues: utility (ref), u57 (copy), Start (copy), u54 (ref), u1 (ref), CollectionService (ref)
            local MeshDecals, v63 = utility.getMeshDecals(u57, Start);

            local function add(p64) -- Line: 481
                -- upvalues: u54 (ref)
                if typeof(p64) == "Instance" then
                    p64 = p64.Texture or p64;
                end;

                if p64 ~= "" then
                    if u54[p64] then
                        return;
                    end;

                    u54[p64] = true;
                end;
            end;

            for _, v in MeshDecals do
                local v65;

                if typeof(v) == "Instance" then
                    v65 = v.Texture or v;
                else
                    v65 = v;
                end;

                if v65 ~= "" then
                    if not u54[v65] then
                        u54[v65] = true;
                    end;
                end;
            end;

            for i, v in v63 do
                local v66 = false;
                local v67;

                if u1 then
                    v67 = v;

                    for _, v2 in CollectionService:GetTags(i) do
                        if v2:match("^_local_flipbook_") then
                            v66 = true;
                            break;
                        end;
                    end;
                else
                    v67 = v;
                end;

                for _, v2 in v67 do
                    local v68 = `{v66 and "rbxtemp://" or "rbxassetid://"}{v2}`;

                    if typeof(v68) == "Instance" then
                        v68 = v68.Texture or v68;
                    end;

                    if v68 ~= "" then
                        if not u54[v68] then
                            u54[v68] = true;
                        end;
                    end;
                end;
            end;
        end;

        v69();

        if u1 then
            local v70 = utility.reboundfn(1, v69);
            table.insert(v62, Start.DescendantAdded:Connect(v70));
            table.insert(v62, Start.DescendantRemoving:Connect(v70));
        end;

        u55[u57] = v62;
    end;

    for _, v in CollectionService:GetTagged(utility.TEXTURE_LOAD_TAG) do
        loadTextures(v);
    end;

    CollectionService:GetInstanceAddedSignal(utility.TEXTURE_LOAD_TAG):Connect(loadTextures);
    CollectionService:GetInstanceRemovedSignal(utility.TEXTURE_LOAD_TAG):Connect(function(p71) -- Line: 555
        -- upvalues: u55 (copy), utility (ref)
        local v72 = u55[p71];

        if v72 then
            utility.cleanupScope(v72);
            u55[p71] = nil;
        end;
    end);
    table.insert(u3.scope, function() -- Line: 564
        -- upvalues: u55 (copy), utility (ref)
        for _, v in u55 do
            utility.cleanupScope(v);
        end;
    end);
    local u73 = {};
    local u74 = {};
    local u75 = 0;
    local u76 = nil;

    local function tickEntry(u77, u78, p79) -- Line: 577
        -- upvalues: cullingActive (ref), canemit (ref), utility (ref), u3 (ref), Promise (ref), mesh (ref), assembleMeshVFX (ref), bezier (ref)
        if u78.speed == 0 then
            return;
        end;

        if p79 - u78.last <= 1 / u78.rate / u78.speed then
            return;
        end;

        u78.last = p79;

        if cullingActive() then
            if not u78.nextcull or u78.nextcull <= p79 then
                u78.culled = not canemit(u77, true);
                u78.nextcull = p79 + 0.1;
            end;
        else
            u78.culled = false;
            u78.nextcull = nil;
        end;

        if u78.culled then
            return;
        end;

        task.spawn(function() -- Line: 590
            -- upvalues: utility (ref), u3 (ref), u78 (copy), u77 (copy), Promise (ref), mesh (ref), assembleMeshVFX (ref), bezier (ref)
            local u80 = {
                depth = 0
            };

            local function cleanup() -- Line: 593
                -- upvalues: utility (ref), u80 (copy)
                utility.cleanupScope(u80);
            end;

            table.insert(u3.scope, cleanup);

            if u78.isMesh then
                local Start = u77:FindFirstChild("Start");

                if Start then
                    local v81 = {};

                    for i = 1, u78.emitCount do
                        table.insert(v81, Promise.new(function(p82) -- Line: 603
                            -- upvalues: utility (ref), u77 (ref), mesh (ref), assembleMeshVFX (ref), Start (copy), u80 (copy)
                            utility.try(`failed to emit mesh '{u77:GetFullName()}' with error: %s`, mesh.emit, u77, assembleMeshVFX(Start, u80), u80, 1, true);
                            p82();
                        end));
                        local _ = i;
                    end;

                    Promise.all(v81):await();
                else
                    u77:RemoveTag(utility.ENABLED_VFX_TAG);
                end;
            elseif u78.isBezier then
                local v83 = u77:FindFirstChildOfClass("Part");

                if v83 then
                    local v84 = v83:Clone();
                    v84.Locked = true;
                    table.insert(u80, v84);
                    utility.try(`failed to emit bezier '{u77:GetFullName()}' with error: %s`, bezier.emit, u77, v84, u80, true);
                end;
            end;

            local table_find_ret = table.find(u3.scope, cleanup);

            if table_find_ret then
                table.remove(u3.scope, table_find_ret);
            end;

            utility.cleanupScope(u80);
        end);
    end;

    local function ensureMaster() -- Line: 632
        -- upvalues: u76 (ref), u75 (ref), RunService (ref), u74 (copy), tickEntry (copy)
        if u76 then
            return;
        end;

        if u75 == 0 then
            return;
        end;

        u76 = RunService.Heartbeat:Connect(function() -- Line: 635
            -- upvalues: u74 (ref), tickEntry (ref)
            local os_clock_ret = os.clock();

            for i, v in pairs(u74) do
                if v.enabled then
                    tickEntry(i, v, os_clock_ret);
                end;
            end;
        end);
    end;

    local function maybeStopMaster() -- Line: 645
        -- upvalues: u76 (ref), u75 (ref)
        if u76 and u75 == 0 then
            u76:Disconnect();
            u76 = nil;
        end;
    end;

    local function removeEnabledEffect(p85: userdata) -- Line: 652
        -- upvalues: u73 (copy), utility (ref), u74 (copy), u75 (ref), u76 (ref)
        local v86 = u73[p85];

        if v86 then
            utility.cleanupScope(v86);
        end;

        u73[p85] = nil;
        local v87 = u74[p85];

        if v87 and v87.enabled then
            u75 = u75 - 1;
        end;

        u74[p85] = nil;

        if u76 and u75 == 0 then
            u76:Disconnect();
            u76 = nil;
        end;
    end;

    local function addEnabledEffect(u88: userdata) -- Line: 664
        -- upvalues: u73 (copy), utility (ref), u74 (copy), u75 (ref), u76 (ref), addEnabledEffect (copy), RunService (ref), tickEntry (copy)
        if u73[u88] then
            return;
        end;

        local v89 = utility.isMeshVFX(u88);
        local v90 = u88:HasTag(utility.BEZIER_TAG);

        if not (v89 or v90) then
            return;
        end;

        local v91 = {};
        u73[u88] = v91;
        table.insert(v91, u88.AncestryChanged:Connect(function() -- Line: 675
            -- upvalues: u88 (copy), u74 (ref), u73 (ref), utility (ref), u75 (ref), u76 (ref), addEnabledEffect (ref)
            local v92 = u88:IsDescendantOf(workspace);

            if not v92 then
                if u88.Parent == nil then
                    v92 = false;
                else
                    v92 = u88.Parent:HasTag("AllowEmitting");
                end;
            end;

            if v92 ~= (u74[u88] ~= nil) then
                local v93 = u88;
                local v94 = u73[v93];

                if v94 then
                    utility.cleanupScope(v94);
                end;

                u73[v93] = nil;
                local v95 = u74[v93];

                if v95 and v95.enabled then
                    u75 = u75 - 1;
                end;

                u74[v93] = nil;

                if u76 and u75 == 0 then
                    u76:Disconnect();
                    u76 = nil;
                end;

                addEnabledEffect(u88);
            end;
        end));

        if not (u88:IsDescendantOf(workspace) or u88.Parent and u88.Parent:HasTag("AllowEmitting")) then
            return;
        end;

        local u96 = {
            last = 0,
            isMesh = v89,
            isBezier = v90,
            rate = utility.getAttribute(u88, "Rate", 5),
            speed = u88:GetAttribute("SpeedOverride") or 1,
            enabled = utility.getAttribute(u88, "Enabled", true),
            emitCount = utility.getAttribute(u88, "EmitCount", 1)
        };
        u74[u88] = u96;

        if u96.enabled then
            u75 = u75 + 1;

            if not u76 and u75 ~= 0 then
                u76 = RunService.Heartbeat:Connect(function() -- Line: 635
                    -- upvalues: u74 (ref), tickEntry (ref)
                    local os_clock_ret = os.clock();

                    for i, v in pairs(u74) do
                        if v.enabled then
                            tickEntry(i, v, os_clock_ret);
                        end;
                    end;
                end);
            end;
        end;

        local AttributeChangedSignal = u88:GetAttributeChangedSignal("Rate");
        table.insert(v91, AttributeChangedSignal:Connect(function() -- Line: 703
            -- upvalues: u96 (copy), utility (ref), u88 (copy)
            u96.rate = utility.getAttribute(u88, "Rate", 5);
        end));
        local AttributeChangedSignal2 = u88:GetAttributeChangedSignal("SpeedOverride");
        table.insert(v91, AttributeChangedSignal2:Connect(function() -- Line: 706
            -- upvalues: u96 (copy), u88 (copy)
            u96.speed = u88:GetAttribute("SpeedOverride") or 1;
        end));
        local AttributeChangedSignal3 = u88:GetAttributeChangedSignal("EmitCount");
        table.insert(v91, AttributeChangedSignal3:Connect(function() -- Line: 709
            -- upvalues: u96 (copy), utility (ref), u88 (copy)
            u96.emitCount = utility.getAttribute(u88, "EmitCount", 1);
        end));
        local AttributeChangedSignal4 = u88:GetAttributeChangedSignal("Enabled");
        table.insert(v91, AttributeChangedSignal4:Connect(function() -- Line: 712
            -- upvalues: utility (ref), u88 (copy), u96 (copy), u75 (ref), u76 (ref), RunService (ref), u74 (ref), tickEntry (ref)
            local Attribute = utility.getAttribute(u88, "Enabled", true);

            if not Attribute or u96.enabled then
                if not Attribute and u96.enabled then
                    u96.enabled = false;
                    u75 = u75 - 1;

                    if u76 and u75 == 0 then
                        u76:Disconnect();
                        u76 = nil;
                    end;
                end;

                return;
            end;

            u96.enabled = true;
            u75 = u75 + 1;

            if u76 then
                return;
            end;

            if u75 == 0 then
                return;
            end;

            u76 = RunService.Heartbeat:Connect(function() -- Line: 635
                -- upvalues: u74 (ref), tickEntry (ref)
                local os_clock_ret = os.clock();

                for i, v in pairs(u74) do
                    if v.enabled then
                        tickEntry(i, v, os_clock_ret);
                    end;
                end;
            end);
        end));
    end;

    for _, v in CollectionService:GetTagged(utility.ENABLED_VFX_TAG) do
        addEnabledEffect(v);
    end;

    CollectionService:GetInstanceAddedSignal(utility.ENABLED_VFX_TAG):Connect(addEnabledEffect);
    CollectionService:GetInstanceRemovedSignal(utility.ENABLED_VFX_TAG):Connect(removeEnabledEffect);
    table.insert(u3.scope, function() -- Line: 733
        -- upvalues: u76 (ref), u73 (copy), utility (ref)
        if u76 then
            u76:Disconnect();
            u76 = nil;
        end;

        for _, v in u73 do
            utility.cleanupScope(v);
        end;
    end);
end;

function u3.deinit() -- Line: 740
    -- upvalues: u3 (copy), RunService (copy), u1 (copy), utility (copy), bezier (copy), shockwave_ring (copy), shockwave_line (copy), shockwave_debris (copy)
    if not u3.setup then
        return;
    end;

    u3.setup = false;
    shared.vfx = nil;

    if RunService:IsServer() and not u1 then
        return;
    end;

    utility.cleanupScope(u3.scope);
    bezier.deinit();
    shockwave_ring.deinit();
    shockwave_line.deinit();
    shockwave_debris.deinit();
end;

local function emittable(p97) -- Line: 761
    -- upvalues: utility (copy)
    return p97:IsA("ParticleEmitter") or (p97:IsA("Beam") or p97:IsA("Trail")) or (p97:IsA("Model") or p97:IsA("RayValue") or (p97:IsA("Part") or p97:HasTag(utility.BEZIER_TAG)));
end;

function u3.emit(p98, ...) -- Line: 765
    -- upvalues: u3 (copy), logger (copy), canemit (copy), Promise (copy), utility (copy), particle (copy), beam (copy), bezier (copy), mesh (copy), assembleMeshVFX (copy), spin (copy), tween_property (copy), shockwave_ring (copy), shockwave_debris (copy), shockwave_line (copy), screen (copy), emittable (copy)
    if not u3.setup then
        logger.error("not initialized");
    end;

    local u99 = {};
    local u100 = {};
    local u101 = 1;

    local function emit(u102: userdata, u103: number) -- Line: 775
        -- upvalues: canemit (ref), u101 (ref), Promise (ref), utility (ref), u100 (copy), u99 (copy), particle (ref), beam (ref), bezier (ref), mesh (ref), assembleMeshVFX (ref), spin (ref), tween_property (ref), shockwave_ring (ref), shockwave_debris (ref), shockwave_line (ref)
        if canemit(u102, false, u101) then
            return Promise.new(function(p104) -- Line: 777
                -- upvalues: u103 (copy), u102 (copy), utility (ref), u100 (ref), u99 (ref), particle (ref), u101 (ref), beam (ref), bezier (ref), Promise (ref), mesh (ref), assembleMeshVFX (ref), spin (ref), tween_property (ref), shockwave_ring (ref), shockwave_debris (ref), shockwave_line (ref)
                (function() -- Line: 778, Name: run
                    -- upvalues: u103 (ref), u102 (ref), utility (ref), u100 (ref), u99 (ref), particle (ref), u101 (ref), beam (ref), bezier (ref), Promise (ref), mesh (ref), assembleMeshVFX (ref), spin (ref), tween_property (ref), shockwave_ring (ref), shockwave_debris (ref), shockwave_line (ref)
                    local u105 = {
                        depth = u103
                    };

                    if u102:IsA("ParticleEmitter") then
                        if u102.Texture == "" then
                            return;
                        end;

                        if u102:IsDescendantOf(workspace) then
                            utility.try(`failed to emit particle '{u102:GetFullName()}' with error: %s`, particle.emit, u102, u102, u105, u101);
                            utility.cleanupScope(u105);
                        else
                            local v106, v107 = utility.cloneParticleAncestry(u102, u100);

                            if not v106 then
                                return;
                            end;

                            table.insert(u105, v107);
                            local v108 = u102:Clone();
                            v108.Archivable = false;
                            v108.Parent = v106;
                            game.Debris:AddItem(v108, 30);

                            if not u99[v107] then
                                v107.Parent = workspace:FindFirstChild("Thrown") or workspace;
                            end;

                            if u99[v107] then
                                local v109 = u99;
                                v109[v107] = v109[v107] + 1;
                            else
                                u99[v107] = 1;
                            end;

                            utility.try(`failed to emit particle '{u102:GetFullName()}' with error: %s`, particle.emit, u102, v108, u105, u101);
                            local v110 = u99;
                            v110[v107] = v110[v107] - 1;

                            if u99[v107] <= 0 then
                                utility.cleanupScope(u105);
                            end;
                        end;
                    elseif u102:IsA("Beam") then
                        local v111 = u102:Clone();
                        v111.Archivable = false;
                        v111.Parent = workspace:FindFirstChild("Thrown") or workspace;
                        game.Debris:AddItem(v111, 30);
                        table.insert(u105, v111);
                        utility.try(`failed to emit beam '{u102:GetFullName()}' with error: %s`, beam.emit, u102, v111, u105, u101);
                        utility.cleanupScope(u105);
                    elseif u102:IsA("Trail") then
                        u102.Enabled = true;
                    elseif u102:HasTag(utility.BEZIER_TAG) then
                        local v112 = u102:FindFirstChildOfClass("Part");

                        if not v112 then
                            return;
                        end;

                        if u102:GetAttribute("Enabled") then
                            u102:SetAttribute("Enabled", false);
                        end;

                        local v113 = v112:Clone();
                        v113.Locked = true;
                        table.insert(u105, v113);
                        utility.try(`failed to emit bezier '{u102:GetFullName()}' with error: %s`, bezier.emit, u102, v113, u105);
                        utility.cleanupScope(u105);
                    elseif utility.isMeshVFX(u102) then
                        local Start = u102:FindFirstChild("Start");

                        if not Start then
                            return;
                        end;

                        if u102:GetAttribute("Enabled") then
                            u102:SetAttribute("Enabled", false);
                        end;

                        local v114 = {};

                        for i = 1, utility.getAttribute(u102, "EmitCount", 1) do
                            table.insert(v114, Promise.new(function(p115) -- Line: 889
                                -- upvalues: utility (ref), u102 (ref), mesh (ref), assembleMeshVFX (ref), Start (copy), u105 (copy), u101 (ref)
                                utility.try(`failed to emit mesh '{u102:GetFullName()}' with error: %s`, mesh.emit, u102, assembleMeshVFX(Start, u105), u105, u101);
                                p115();
                            end));
                            local _ = i;
                        end;

                        Promise.all(v114):await();
                        utility.cleanupScope(u105);
                    elseif u102:IsA("Model") then
                        if utility.lock(u102) then
                            return;
                        end;

                        utility.try(`failed to emit spinning model '{u102:GetFullName()}' with error: %s`, spin.emit, u102, u105);
                        utility.cleanupScope(u105);
                        utility.unlock(u102);
                    elseif u102:IsA("RayValue") then
                        if u102:HasTag(utility.SCREENSHAKE_TAG) then
                            utility.cleanupScope(u105);
                        else
                            if not u102.Parent or utility.lock(u102) then
                                return;
                            end;

                            utility.try(`failed to emit tween property '{u102:GetFullName()}' with error: %s`, tween_property.emit, u102.Parent, u102, u105);
                            utility.unlock(u102);
                            utility.cleanupScope(u105);
                        end;
                    end;

                    local v116 = u102:IsA("Part") and utility.findFirstClassWithTag(u102, "Attachment", utility.SHOCKWAVE_TAG);

                    if v116 then
                        local Name = u102.Parent.Name;

                        if Name == "Rings" then
                            utility.try(`failed to emit shockwave ring '{u102:GetFullName()}' with error: %s`, shockwave_ring.emit, v116, u102, u105);
                            utility.cleanupScope(u105);

                            return;
                        end;

                        if Name == "Debris" then
                            utility.try(`failed to emit shockwave debris '{u102:GetFullName()}' with error: %s`, shockwave_debris.emit, v116, u102, u105);
                            utility.cleanupScope(u105);

                            return;
                        end;

                        if Name == "Lines" then
                            utility.try(`failed to emit shockwave line '{u102:GetFullName()}' with error: %s`, shockwave_line.emit, v116, u102, u105);
                            utility.cleanupScope(u105);
                        end;
                    end;
                end)();
                p104();
            end);
        end;

        return Promise.resolve();
    end;

    local v117 = { ... };

    if typeof(p98) == "number" then
        u101 = p98;
    else
        table.insert(v117, p98);
    end;

    local u118 = {};

    local function emitAll(p119: number, p120: table, p121: table) -- Line: 997
        -- upvalues: utility (ref), screen (ref), emitAll (copy), u118 (copy), Promise (ref), emittable (ref), emit (copy)
        for _, v in p120 do
            if v:IsA("BasePart") and (v:GetAttribute("Enabled") and not utility.findFirstClassWithTag(v, "Attachment", utility.SHOCKWAVE_TAG)) then
                if not utility.lock(v) then
                    local v122 = v:FindFirstAncestorOfClass("Model");

                    if not (v122 and (v122:GetAttribute("SpinRotation") ~= Vector3.new(0, 0, 0) or (v122:GetAttribute("Scale_Start") ~= 1 or v122:GetAttribute("Scale_End") ~= 1))) then
                        local coroutine_running_ret = coroutine.running();
                        local u123 = {
                            depth = p119
                        };

                        if utility.try(`failed to emit screen effect '{v:GetFullName()}' with error: %s`, screen.emit, v, u123) then
                            if #v:GetDescendants() == 0 then
                                utility.cleanupScope(u123);

                                return;
                            end;

                            local v124 = {};
                            emitAll(p119 + 1, v:GetChildren(), v124);
                            local v125 = Promise.all(v124);
                            table.insert(u118, v125:finally(function() -- Line: 1043
                                -- upvalues: utility (ref), v (copy), coroutine_running_ret (copy), u123 (copy)
                                utility.unlock(v, coroutine_running_ret);
                                utility.cleanupScope(u123);
                            end));
                        end;
                    end;
                end;
            else
                if emittable(v) then
                    table.insert(p121, emit(v, p119));
                end;

                if not (v:HasTag(utility.BEZIER_TAG) or (utility.isMeshVFX(v) or (v:IsA("Beam") or (v:IsA("Trail") or (v:IsA("ParticleEmitter") or v:IsA("BasePart") and utility.findFirstClassWithTag(v, "Attachment", utility.SHOCKWAVE_TAG)))))) then
                    emitAll(p119 + 1, v:GetChildren(), p121);
                end;
            end;
        end;
    end;

    emitAll(0, v117, u118);

    return {
        Finished = Promise.all(u118)
    };
end;

return u3;