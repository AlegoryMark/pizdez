-- ModuleScript: Runtime
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local script_Schema = require(script.Schema);
local script_Gradient = require(script.Gradient);
local script_Lightning = require(script.Lightning);
local script_LiveSource = require(script.LiveSource);
local script_Rest = require(script.Rest);
local script_TimeScale = require(script.TimeScale);
local u1 = {
    Particle = "TimeScale",
    Beam = "TextureSpeed"
};
local u2 = {};
u2.__index = u2;
u2.Schema = script_Schema;

function u2.new(p3) -- Line: 15
    -- upvalues: u2 (copy)
    local v4 = setmetatable({}, u2);
    v4.active = {};
    v4.jobs = {};
    v4.maxActive = p3 and p3.maxActive or (1 / 0);
    v4.random = Random.new();
    v4.time = 0;
    v4.prepared = {};
    v4.generation = 0;
    v4.sourceGenerations = {};
    v4.destroyed = false;
    v4.live = {};
    v4.liveAt = 0;

    return v4;
end;

function u2._start(u5) -- Line: 27
    -- upvalues: RunService (copy), script_Rest (copy)
    if u5.connection then
        return;
    end;

    u5.connection = RunService.Heartbeat:Connect(function(p6) -- Line: 29
        -- upvalues: script_Rest (ref), u5 (copy)
        local v7 = script_Rest.Step(u5, p6);

        if v7 then
            u5:_step(v7);
        end;
    end);
end;

function u2._folder(p8) -- Line: 37
    if not (p8.folder and p8.folder.Parent) then
        p8.folder = Instance.new("Folder");
        p8.folder.Name = "VoidEmitter_Preview";
        p8.folder.Archivable = false;
        p8.folder.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
    end;

    return p8.folder;
end;

function u2._spawn(p9, p10, p11, p12, p13) -- Line: 47
    -- upvalues: script_LiveSource (copy), script_Lightning (copy)
    if #p9.active >= p9.maxActive or not p10.Parent then
        return;
    end;

    local Origin = p10:FindFirstChild("Origin");

    if not (Origin and Origin:IsA("BasePart")) then
        return;
    end;

    local Attribute = p10:GetAttribute("FXKind");
    local v14, v15;

    if Attribute == "Part" then
        local Template = p10:FindFirstChild("Template");

        if not (Template and Template:IsA("BasePart")) then
            return;
        end;

        if p9.prepared[p10] then
            Template = p9.prepared[p10].part or Template;
        end;

        v14 = Template:Clone();
        v14.CFrame = Origin.CFrame;
        v15 = v14;
    else
        v14 = Origin:Clone();
        v15 = v14:FindFirstChild("Visual");

        if not v15 and Attribute ~= "Lightning" then
            v14:Destroy();

            return;
        end;
    end;

    v14.Name = "FX_" .. Attribute;
    v14.Archivable = false;
    v14.Anchored = true;
    v14.CanCollide = false;
    v14.CanQuery = false;
    v14.CanTouch = false;
    local math_rad_ret = math.rad(p11.Spread);
    local v16 = p9.random:NextNumber(0, 6.283185307179586);
    local v17 = p9.random:NextNumber(math.cos(math_rad_ret), 1);
    local math_sqrt_ret = math.sqrt(1 - v17 * v17);
    local CFrame2 = Origin.CFrame;
    local v18 = math_sqrt_ret * math.cos(v16);
    local v19 = math_sqrt_ret * math.sin(v16);
    local v20 = CFrame2:VectorToWorldSpace((Vector3.new(v18, v17, v19)));
    local v21 = {
        age = 0,
        offset = Vector3.new(0, 0, 0),
        holder = v14,
        visual = v15,
        origin = Origin,
        kind = Attribute,
        data = p11,
        source = p10,
        velocity = v20 * p11.Speed,
        cframe = Origin.CFrame,
        baseSize = v14.Size,
        direction = v20,
        stamp = p13,
        rooted = p10:IsDescendantOf(game)
    };

    if Attribute == "Part" then
        Origin = p9.prepared[p10] and p9.prepared[p10].part or (p10.Template or Origin);
    end;

    v21.cloneMap = script_LiveSource.Map(Origin, v14);

    if Attribute == "Part" then
        v21.specialMesh = v15:FindFirstChildOfClass("SpecialMesh");

        if v21.specialMesh then
            v21.baseMeshScale = v21.specialMesh.Scale;
        end;
    end;

    if Attribute == "Lightning" then
        v21.bolt = script_Lightning.Create(v14, p11, p9.random);
    end;

    if Attribute == "Particle" then
        v15.Enabled = false;
        v15.Lifetime = NumberRange.new(p11.Lifetime);
        v15.Speed = NumberRange.new(p11.Speed);
        v15.SpreadAngle = Vector2.new(p11.Spread, p11.Spread);
        v15.Acceleration = Vector3.new(0, p11.Gravity, 0);
        local v22 = {};

        for _, v in p11.ColorOverLife.Keypoints do
            local Value = v.Value;
            table.insert(v22, ColorSequenceKeypoint.new(v.Time, Color3.new(Value.R * p11.Tint.R, Value.G * p11.Tint.G, Value.B * p11.Tint.B)));
        end;

        v15.Color = ColorSequence.new(v22);
        local Fade = p11.Fade;
        v15.Size = p11.Scale;
        v15.Transparency = Fade;
        v15.LockedToPart = p11.Follow;
        v15.LightEmission = 0.8;
    elseif Attribute == "Beam" then
        v15.Enabled = true;
        v15.Color = ColorSequence.new(p11.Tint);
    elseif Attribute == "Light" then
        v15.Enabled = true;
        v15.Color = p11.Tint;
    end;

    p9:_render(v21, 0);
    v14.Parent = p9:_folder();

    if Attribute == "Particle" then
        v15:Emit((math.clamp(p12 or 1, 1, 500)));
    end;

    table.insert(p9.active, v21);
end;

function u2._burst(p23, p24, p25, p26, p27) -- Line: 112
    if p24:GetAttribute("FXKind") == "Particle" then
        if p26 > 0 then
            p23:_spawn(p24, p25, p26, p27);
        end;
    else
        for i = 1, math.min(p26, p23.maxActive - #p23.active) do
            p23:_spawn(p24, p25, 1, p27);
            local _ = i;
        end;
    end;
end;

function u2._render(p28, p29, p30) -- Line: 121
    -- upvalues: script_Schema (copy), script_Lightning (copy)
    local data = p29.data;
    local visual = p29.visual;
    local math_clamp_ret = math.clamp(p29.age / data.Lifetime, 0, 1);
    local math_max_ret = math.max(0.001, script_Schema.Sample(data.Scale, math_clamp_ret));
    local v31 = script_Schema.Sample(data.Fade, math_clamp_ret);
    local v32 = script_Schema.ColorAt(data.ColorOverLife, math_clamp_ret);
    local Color3_new_ret = Color3.new(data.Tint.R * v32.R, data.Tint.G * v32.G, data.Tint.B * v32.B);
    local v33 = data.Follow and p29.origin.Parent and p29.origin.CFrame or p29.cframe;

    if p29.kind == "Part" then
        p29.offset = p29.offset + (p29.velocity * p30 + Vector3.new(0, data.Gravity * 0.5 * p30 * p30, 0));
        p29.velocity = p29.velocity + Vector3.new(0, data.Gravity * p30, 0);
        p29.holder.CFrame = (v33 + p29.offset) * CFrame.Angles(0, math.rad(data.Spin) * p29.age, 0);
        visual.Size = p29.baseSize * math_max_ret;

        if p29.specialMesh then
            p29.specialMesh.Scale = p29.baseMeshScale * math_max_ret;
        end;

        visual.Color = Color3_new_ret;
        visual.Transparency = v31;

        for _, child in visual:GetChildren() do
            if child:IsA("Decal") or child:IsA("Texture") then
                child.Transparency = v31;
                child.Color3 = Color3_new_ret;
            end;
        end;

        return;
    end;

    p29.holder.CFrame = v33;

    if p29.kind ~= "Beam" then
        if p29.kind ~= "Light" then
            if p29.kind == "Lightning" then
                script_Lightning.Update(p29.bolt, data, p29.age, math_max_ret, v31, Color3_new_ret);
            end;

            return;
        end;

        visual.Color = Color3_new_ret;
        visual.Brightness = data.Brightness * math_max_ret * math.max(0, 1 - v31);
        visual.Range = data.Range;

        return;
    end;

    visual.Color = ColorSequence.new(Color3_new_ret);
    local v34 = data.Width * math_max_ret;
    visual.Width0 = data.Width * math_max_ret;
    visual.Width1 = v34;
    visual.Transparency = NumberSequence.new(v31);
end;

function u2._refreshRecord(p35, p36, p37) -- Line: 156
    -- upvalues: script_LiveSource (copy), script_Lightning (copy)
    local data = p36.data;
    local v38 = p36.age / data.Lifetime * p37.Lifetime;
    p36.data = p37;
    p36.age = v38;

    if p37.Speed ~= data.Speed then
        p36.velocity = p36.velocity + p36.direction * (p37.Speed - data.Speed);
    end;

    for i, v in p36.cloneMap do
        if v.Parent and i.Parent then
            script_LiveSource.Copy(i, v);
        end;
    end;

    local Template = p36.source:FindFirstChild("Template");

    if p36.kind == "Part" and Template then
        p36.baseSize = p35.prepared[p36.source] and p35.prepared[p36.source].part.Size or Template.Size;
        local v39 = Template:FindFirstChildOfClass("SpecialMesh");

        if p36.specialMesh and v39 then
            p36.baseMeshScale = v39.Scale;
        end;
    end;

    if p36.kind == "Particle" then
        local visual = p36.visual;
        local NumberRange_new_ret = NumberRange.new(p37.Lifetime);
        local NumberRange_new_ret2 = NumberRange.new(p37.Speed);
        visual.Lifetime = NumberRange_new_ret;
        visual.Speed = NumberRange_new_ret2;
        local Vector2_new_ret = Vector2.new(p37.Spread, p37.Spread);
        local Vector3_new_ret = Vector3.new(0, p37.Gravity, 0);
        visual.SpreadAngle = Vector2_new_ret;
        visual.Acceleration = Vector3_new_ret;
        local v40 = {};

        for _, v in p37.ColorOverLife.Keypoints do
            local Value = v.Value;
            table.insert(v40, ColorSequenceKeypoint.new(v.Time, Color3.new(Value.R * p37.Tint.R, Value.G * p37.Tint.G, Value.B * p37.Tint.B)));
        end;

        local ColorSequence_new_ret = ColorSequence.new(v40);
        local Scale = p37.Scale;
        local Fade = p37.Fade;
        local Follow = p37.Follow;
        visual.Color = ColorSequence_new_ret;
        visual.Size = Scale;
        visual.Transparency = Fade;
        visual.LockedToPart = Follow;
    elseif p36.kind == "Lightning" then
        if p37.Segments ~= data.Segments then
            for _, v in p36.bolt.beams do
                v:Destroy();
            end;

            for _, v in p36.bolt.points do
                v:Destroy();
            end;

            p36.bolt = script_Lightning.Create(p36.holder, p37, p35.random);
        end;

        p36.bolt.phase = -1;
    end;

    p35:_render(p36, 0);
end;

local function recolor(p41, p42) -- Line: 191
    -- upvalues: script_Schema (copy)
    local mesh = p41.mesh;
    local v43 = (1 / 0);
    local v44 = (-1 / 0);

    for _, v in mesh:GetVertices() do
        local v45 = mesh:GetPosition(v)[p42.GradientAxis];
        v43 = math.min(v43, v45);
        v44 = math.max(v44, v45);
    end;

    for _, v in mesh:GetFaces() do
        local FaceColors = mesh:GetFaceColors(v);

        for i, v2 in mesh:GetFaceVertices(v) do
            local v46 = (mesh:GetPosition(v2)[p42.GradientAxis] - v43) / math.max(0.00001, v44 - v43);
            mesh:SetColor(FaceColors[i], script_Schema.ColorAt(p42.SurfaceColors, v46));
        end;
    end;
end;

function u2._liveGradient(u47, u48, u49) -- Line: 204
    -- upvalues: script_LiveSource (copy), recolor (copy), script_Gradient (copy), script_Schema (copy)
    if u48:GetAttribute("FXKind") ~= "Part" then
        return;
    end;

    local u50 = u47.live[u48];
    local v51 = u47.prepared[u48];

    if u49.SurfaceGradient and v51 then
        if u50.gradientAxis ~= u49.GradientAxis or not script_LiveSource.Equal(u50.gradientColors, u49.SurfaceColors) then
            recolor(v51, u49);
            local GradientAxis = u49.GradientAxis;
            u50.gradientColors = u49.SurfaceColors;
            u50.gradientAxis = GradientAxis;
        end;

        local v52 = u48.Template:FindFirstChildOfClass("SpecialMesh");
        v51.part.Size = v52 and v52.Scale or u48.Template.Size;
    elseif u49.SurfaceGradient and not u50.preparing then
        u50.preparing = true;
        task.spawn(function() -- Line: 217
            -- upvalues: script_Gradient (ref), u48 (copy), u49 (copy), u47 (copy), u50 (copy), script_Schema (ref)
            local success, result = pcall(script_Gradient.Prepare, u48.Template, u49);

            if u47.destroyed or u47.live[u48] ~= u50 then
                if success then
                    result.part:Destroy();
                    result.mesh:Destroy();
                end;

                return;
            end;

            u50.preparing = false;

            if not success then
                warn(result);

                return;
            end;

            if not script_Schema.Read(u48).SurfaceGradient then
                result.part:Destroy();
                result.mesh:Destroy();

                return;
            end;

            u47.prepared[u48] = result;
            u50.gradientColors = nil;
            u50.gradientAxis = nil;
            u50.dirty = true;
            u50.replacePart = true;
        end);
    elseif not u49.SurfaceGradient and v51 then
        u47.prepared[u48] = nil;
        u50.replacePart = true;
        u50.retiredPrepared = v51;
    end;

    if u50.replacePart then
        u50.replacePart = false;

        for _, v in u47.active do
            if v.source == u48 and v.kind == "Part" then
                local v53 = u47.prepared[u48] and u47.prepared[u48].part or u48.Template;
                local v54 = v53:Clone();
                v54.Name = v.holder.Name;
                v54.Archivable = false;
                v54.Anchored = true;
                v54.CanCollide = false;
                v54.CanQuery = false;
                v54.CanTouch = false;
                v54.CFrame = v.holder.CFrame;
                local holder = v.holder;
                local Size = v54.Size;
                v.holder = v54;
                v.visual = v54;
                v.baseSize = Size;
                v.specialMesh = v54:FindFirstChildOfClass("SpecialMesh");

                if v.specialMesh then
                    v.baseMeshScale = v.specialMesh.Scale;
                end;

                v.cloneMap = script_LiveSource.Map(v53, v54);
                u47:_render(v, 0);
                v54.Parent = holder.Parent;
                holder:Destroy();
            end;
        end;
    end;

    if u50.retiredPrepared then
        u50.retiredPrepared.part:Destroy();
        u50.retiredPrepared.mesh:Destroy();
        u50.retiredPrepared = nil;
    end;
end;

function u2._refreshLive(u55) -- Line: 254
    -- upvalues: script_Schema (copy)
    if u55.time < u55.liveAt then
        return;
    end;

    u55.liveAt = u55.time + 0.03333333333333333;
    local v56 = {};

    for _, v in u55.jobs do
        v56[v.source] = true;
    end;

    for _, v in u55.active do
        v56[v.source] = true;
    end;

    for i, v in u55.live do
        if i.Parent and v56[i] then
            if v:Consume() then
                local u57 = script_Schema.Read(i);
                local success, result = pcall(function() -- Line: 264
                    -- upvalues: u55 (copy), i (copy), u57 (copy)
                    u55:_liveGradient(i, u57);

                    for _, v2 in u55.jobs do
                        if v2.source == i then
                            local Rate = v2.data.Rate;
                            local v58 = u55.time - (v2.lag or 0);

                            if not v2.started then
                                v2.start = v2.created + u57.Delay;
                            end;

                            if u57.Rate == Rate then
                                if not v2.started then
                                    v2.next = v2.start + (u57.Rate > 0 and 1 / u57.Rate or (1 / 0));
                                end;
                            else
                                local v59 = Rate > 0 and (math.clamp((v2.next - v58) * Rate, 0, 1) or 0) or 0;
                                v2.next = u57.Rate > 0 and (math.max(v2.start, v58) + v59 / u57.Rate or (1 / 0)) or (1 / 0);
                            end;

                            v2.data = table.clone(u57);

                            if v2.continuous then
                                local data = v2.data;
                                v2.data.Count = 0;
                                data.Duration = (1 / 0);
                            end;

                            v2.finish = v2.start + v2.data.Duration;
                        end;
                    end;

                    for _, v2 in u55.active do
                        if v2.source == i then
                            u55:_refreshRecord(v2, u57);
                        end;
                    end;
                end);

                if not success then
                    warn("VoidEmitter live update: " .. tostring(result));
                end;
            end;
        else
            v:Destroy();
            u55.live[i] = nil;
        end;
    end;
end;

local u60 = {};
local u61 = {};

local function paceOf(p62, p63) -- Line: 287
    -- upvalues: script_TimeScale (copy), u61 (copy), u60 (copy)
    local v64 = script_TimeScale.Member(p63);
    local v65;

    if v64 then
        v65 = u61;
    else
        v65 = u60;
    end;

    local v66 = v65[p62];

    if v66 == nil then
        v66 = script_TimeScale.Of(p62, v64);
        v65[p62] = v66;
    end;

    return v66;
end;

local u67 = {};

local function gone(p68) -- Line: 299
    -- upvalues: u67 (copy)
    if not p68.rooted then
        return false;
    end;

    local v69 = u67[p68.source];

    if v69 == nil then
        v69 = p68.source:IsDescendantOf(game);
        u67[p68.source] = v69;
    end;

    return not v69;
end;

function u2._step(p70, p71) -- Line: 311
    -- upvalues: u67 (copy), script_TimeScale (copy), u60 (copy), u61 (copy), u1 (copy)
    if p70.destroyed then
        return;
    end;

    p70.time = p70.time + p71;
    table.clear(u67);
    p70:_refreshLive();
    local v72 = script_TimeScale.Active();

    if v72 then
        table.clear(u60);
        table.clear(u61);
    end;

    for i = #p70.jobs, 1, -1 do
        local v73 = p70.jobs[i];
        local v74;

        if v72 then
            local source = v73.source;
            local v75 = script_TimeScale.Member(v73.stamp);
            local v76;

            if v75 then
                v76 = u61;
            else
                v76 = u60;
            end;

            v74 = v76[source];

            if v74 == nil then
                v74 = script_TimeScale.Of(source, v75);
                v76[source] = v74;
            end;
        else
            v74 = 1;
        end;

        if v74 ~= 1 then
            v73.lag = (v73.lag or 0) + (1 - v74) * p71;
        end;

        local v77 = p70.time - (v73.lag or 0);
        local v78;

        if v73.source.Parent then
            local v79;

            if v73.rooted then
                local v80 = u67[v73.source];

                if v80 == nil then
                    v80 = v73.source:IsDescendantOf(game);
                    u67[v73.source] = v80;
                end;

                v79 = not v80;
            else
                v79 = false;
            end;

            if v79 then
                table.remove(p70.jobs, i);
                v78 = i;
            elseif v73.start <= v77 then
                local v81;

                if v73.started then
                    v78 = i;
                    v81 = 256;
                else
                    p70:_burst(v73.source, v73.data, v73.data.Count, v73.stamp);
                    v73.started = true;
                    v78 = i;
                    v81 = 256;
                end;

                while v73.data.Rate > 0 and (v73.next < v73.finish and (v73.next <= v77 and v81 > 0)) do
                    p70:_burst(v73.source, v73.data, 1, v73.stamp);
                    v73.next = v73.next + 1 / v73.data.Rate;
                    v81 = v81 - 1;
                end;

                if v73.finish <= v77 then
                    table.remove(p70.jobs, v78);
                end;
            else
                v78 = i;
            end;
        else
            table.remove(p70.jobs, i);
            v78 = i;
        end;
    end;

    for i = #p70.active, 1, -1 do
        local v82 = p70.active[i];
        local v83;

        if v72 then
            local source = v82.source;
            local v84 = script_TimeScale.Member(v82.stamp);
            local v85;

            if v84 then
                v85 = u61;
            else
                v85 = u60;
            end;

            v83 = v85[source];

            if v83 == nil then
                v83 = script_TimeScale.Of(source, v84);
                v85[source] = v83;
            end;
        else
            v83 = 1;
        end;

        local v86 = p71 * v83;
        v82.age = v82.age + v86;
        local v87;

        if v82.age >= v82.data.Lifetime or not (v82.holder.Parent and v82.source.Parent) then
            v82.holder:Destroy();
            table.remove(p70.active, i);
            v87 = i;
        else
            local v88;

            if v82.rooted then
                local v89 = u67[v82.source];

                if v89 == nil then
                    v89 = v82.source:IsDescendantOf(game);
                    u67[v82.source] = v89;
                end;

                v88 = not v89;
            else
                v88 = false;
            end;

            if v88 then
                v82.holder:Destroy();
                table.remove(p70.active, i);
                v87 = i;
            else
                local v90 = u1[v82.kind];

                if v90 and (v83 ~= 1 or v82.paced) then
                    if not v82.paced then
                        v82.baseRate = v82.visual[v90];
                    end;

                    local visual = v82.visual;
                    local v91;

                    if v90 == "TimeScale" then
                        v91 = math.clamp(v82.baseRate * v83, 0, 1);
                    else
                        v91 = v82.baseRate * v83;
                    end;

                    visual[v90] = v91;
                    v82.paced = v83 ~= 1;
                end;

                local success, result = pcall(p70._render, p70, v82, v86);

                if success then
                    v87 = i;
                else
                    warn("VoidEmitter: " .. tostring(result));
                    v82.holder:Destroy();
                    table.remove(p70.active, i);
                    v87 = i;
                end;
            end;
        end;
    end;
end;

function u2.Emit(p92, p93, p94) -- Line: 368
    -- upvalues: script_Schema (copy), script_TimeScale (copy), script_Gradient (copy), script_LiveSource (copy)
    assert(not p92.destroyed, "Renderer was destroyed");
    local v95 = typeof(p93) == "Instance" and ({ p93 } or p93) or p93;
    local v96 = script_Schema.Collect(v95);

    if #v96 > 0 then
        p92:_start();
    end;

    local generation = p92.generation;
    local v97 = {};

    for _, v in v96 do
        v97[v] = p92.sourceGenerations[v] or 0;
    end;

    local v98 = script_TimeScale.Stamp();

    for _, v in v96 do
        if p92.destroyed or p92.generation ~= generation then
            return 0;
        end;

        local v99 = v97[v];

        if (p92.sourceGenerations[v] or 0) == v99 then
            local v100;
            local v101 = 0;

            while true do
                if v101 == 0 then
                    v101 = -1;
                    v100 = script_Schema.Read(v);

                    if p94 and p94.continuous then
                        v100.Count = 0;
                        v100.Duration = (1 / 0);
                    end;

                    if v100.SurfaceGradient and (v:GetAttribute("FXKind") == "Part" and not p92.prepared[v]) then
                        v101 = 2;
                        continue;
                    end;

                    v101 = 1;
                    continue;
                elseif v101 == 1 then
                    v101 = -1;
                    local v102 = p92.time + v100.Delay;

                    if not p92.live[v] then
                        p92.live[v] = script_LiveSource.new(v);
                    end;

                    local jobs = p92.jobs;
                    local v103 = {
                        started = false,
                        source = v,
                        rooted = v:IsDescendantOf(game),
                        data = v100,
                        stamp = v98,
                        created = p92.time
                    };
                    local v104;

                    if p94 then
                        v104 = p94.continuous == true;
                    else
                        v104 = p94;
                    end;

                    v103.continuous = v104;
                    v103.start = v102;
                    v103.finish = v102 + v100.Duration;
                    v103.next = v102 + (v100.Rate > 0 and 1 / v100.Rate or (1 / 0));
                    table.insert(jobs, v103);
                    v101 = 3;
                    continue;
                elseif v101 == 2 then
                    v101 = -1;
                    local v105 = script_Gradient.Prepare(v.Template, v100);

                    if p92.destroyed or p92.generation ~= generation then
                        v105.part:Destroy();
                        v105.mesh:Destroy();

                        return 0;
                    end;

                    if (p92.sourceGenerations[v] or 0) == v99 then
                        p92.prepared[v] = v105;
                        v101 = 1;
                        continue;
                    end;

                    v105.part:Destroy();
                    v105.mesh:Destroy();
                    v101 = 3;
                    continue;
                elseif v101 == 3 then
                    v101 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;

    return #v96;
end;

function u2.DisableSources(p106, p107) -- Line: 396
    for i in p107 do
        p106.sourceGenerations[i] = (p106.sourceGenerations[i] or 0) + 1;
    end;

    for i = #p106.jobs, 1, -1 do
        local v108;

        if p107[p106.jobs[i].source] then
            table.remove(p106.jobs, i);
            v108 = i;
        else
            v108 = i;
        end;
    end;
end;

function u2.StopSources(p109, p110) -- Line: 401
    for i in p110 do
        p109.sourceGenerations[i] = (p109.sourceGenerations[i] or 0) + 1;
    end;

    for i = #p109.jobs, 1, -1 do
        local v111;

        if p110[p109.jobs[i].source] then
            table.remove(p109.jobs, i);
            v111 = i;
        else
            v111 = i;
        end;
    end;

    for i = #p109.active, 1, -1 do
        local v112 = p109.active[i];
        local v113;

        if p110[v112.source] then
            v112.holder:Destroy();
            table.remove(p109.active, i);
            v113 = i;
        else
            v113 = i;
        end;
    end;

    for i in p110 do
        if p109.live[i] then
            p109.live[i]:Destroy();
            p109.live[i] = nil;
        end;

        local v114 = p109.prepared[i];

        if v114 then
            v114.part:Destroy();
            v114.mesh:Destroy();
            p109.prepared[i] = nil;
        end;
    end;
end;

function u2.Stop(p115) -- Line: 415
    p115.generation = p115.generation + 1;
    table.clear(p115.jobs);

    for _, v in p115.active do
        v.holder:Destroy();
    end;

    table.clear(p115.active);

    if p115.folder then
        p115.folder:Destroy();
        p115.folder = nil;
    end;

    for _, v in p115.prepared do
        v.part:Destroy();
        v.mesh:Destroy();
    end;

    table.clear(p115.prepared);

    for _, v in p115.live do
        v:Destroy();
    end;

    table.clear(p115.live);
end;

function u2.Stats(p116) -- Line: 427
    return #p116.active, #p116.jobs;
end;

function u2.Destroy(p117) -- Line: 428
    if p117.destroyed then
        return;
    end;

    p117:Stop();
    p117.destroyed = true;

    if p117.connection then
        p117.connection:Disconnect();
    end;
end;

return u2;