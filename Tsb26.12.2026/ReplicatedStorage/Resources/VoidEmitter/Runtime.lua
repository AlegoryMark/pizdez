-- ModuleScript: Runtime
-- Path: ReplicatedStorage/Resources/VoidEmitter/Runtime

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local script_Schema = require(script.Schema);
local script_Gradient = require(script.Gradient);
local script_Lightning = require(script.Lightning);
local script_LiveSource = require(script.LiveSource);
local u1 = {};
u1.__index = u1;
u1.Schema = script_Schema;

function u1.new(p2) -- Line: 12
    -- upvalues: u1 (copy), RunService (copy)
    local u3 = setmetatable({}, u1);
    u3.active = {};
    u3.jobs = {};
    u3.maxActive = p2 and p2.maxActive or (1 / 0);
    u3.random = Random.new();
    u3.time = 0;
    u3.prepared = {};
    u3.generation = 0;
    u3.sourceGenerations = {};
    u3.destroyed = false;
    u3.live = {};
    u3.liveAt = 0;
    u3.connection = RunService.Heartbeat:Connect(function(p4) -- Line: 21
        -- upvalues: u3 (copy)
        u3:_step(p4);
    end);

    return u3;
end;

function u1._folder(p5) -- Line: 25
    if not (p5.folder and p5.folder.Parent) then
        p5.folder = Instance.new("Folder");
        p5.folder.Name = "VoidEmitter_Preview";
        p5.folder.Archivable = false;
        p5.folder.Parent = workspace.Terrain;
    end;

    return p5.folder;
end;

function u1._spawn(p6, p7, p8, p9) -- Line: 35
    -- upvalues: script_LiveSource (copy), script_Lightning (copy)
    if #p6.active >= p6.maxActive or not p7.Parent then
        return;
    end;

    local Origin = p7:FindFirstChild("Origin");

    if not (Origin and Origin:IsA("BasePart")) then
        return;
    end;

    local Attribute = p7:GetAttribute("FXKind");
    local v10, v11;

    if Attribute == "Part" then
        local Template = p7:FindFirstChild("Template");

        if not (Template and Template:IsA("BasePart")) then
            return;
        end;

        if p6.prepared[p7] then
            Template = p6.prepared[p7].part or Template;
        end;

        v10 = Template:Clone();
        v10.CFrame = Origin.CFrame;
        v11 = v10;
    else
        v10 = Origin:Clone();
        v11 = v10:FindFirstChild("Visual");

        if not v11 and Attribute ~= "Lightning" then
            v10:Destroy();

            return;
        end;
    end;

    v10.Name = "FX_" .. Attribute;
    v10.Archivable = false;
    v10.Anchored = true;
    v10.CanCollide = false;
    v10.CanQuery = false;
    v10.CanTouch = false;
    local math_rad_ret = math.rad(p8.Spread);
    local v12 = p6.random:NextNumber(0, 6.283185307179586);
    local v13 = p6.random:NextNumber(math.cos(math_rad_ret), 1);
    local math_sqrt_ret = math.sqrt(1 - v13 * v13);
    local CFrame2 = Origin.CFrame;
    local v14 = math_sqrt_ret * math.cos(v12);
    local v15 = math_sqrt_ret * math.sin(v12);
    local v16 = CFrame2:VectorToWorldSpace((Vector3.new(v14, v13, v15)));
    local v17 = {
        age = 0,
        offset = Vector3.new(0, 0, 0),
        holder = v10,
        visual = v11,
        origin = Origin,
        kind = Attribute,
        data = p8,
        source = p7,
        velocity = v16 * p8.Speed,
        cframe = Origin.CFrame,
        baseSize = v10.Size,
        direction = v16
    };

    if Attribute == "Part" then
        Origin = p6.prepared[p7] and p6.prepared[p7].part or (p7.Template or Origin);
    end;

    v17.cloneMap = script_LiveSource.Map(Origin, v10);

    if Attribute == "Part" then
        v17.specialMesh = v11:FindFirstChildOfClass("SpecialMesh");

        if v17.specialMesh then
            v17.baseMeshScale = v17.specialMesh.Scale;
        end;
    end;

    if Attribute == "Lightning" then
        v17.bolt = script_Lightning.Create(v10, p8, p6.random);
    end;

    if Attribute == "Particle" then
        v11.Enabled = false;
        v11.Lifetime = NumberRange.new(p8.Lifetime);
        v11.Speed = NumberRange.new(p8.Speed);
        v11.SpreadAngle = Vector2.new(p8.Spread, p8.Spread);
        v11.Acceleration = Vector3.new(0, p8.Gravity, 0);
        local v18 = {};

        for _, v in p8.ColorOverLife.Keypoints do
            local Value = v.Value;
            table.insert(v18, ColorSequenceKeypoint.new(v.Time, Color3.new(Value.R * p8.Tint.R, Value.G * p8.Tint.G, Value.B * p8.Tint.B)));
        end;

        v11.Color = ColorSequence.new(v18);
        local Fade = p8.Fade;
        v11.Size = p8.Scale;
        v11.Transparency = Fade;
        v11.LockedToPart = p8.Follow;
        v11.LightEmission = 0.8;
    elseif Attribute == "Beam" then
        v11.Enabled = true;
        v11.Color = ColorSequence.new(p8.Tint);
    elseif Attribute == "Light" then
        v11.Enabled = true;
        v11.Color = p8.Tint;
    end;

    p6:_render(v17, 0);
    v10.Parent = p6:_folder();

    if Attribute == "Particle" then
        v11:Emit((math.clamp(p9 or 1, 1, 500)));
    end;

    table.insert(p6.active, v17);
end;

function u1._burst(p19, p20, p21, p22) -- Line: 100
    if p20:GetAttribute("FXKind") == "Particle" then
        if p22 > 0 then
            p19:_spawn(p20, p21, p22);
        end;
    else
        for i = 1, math.min(p22, p19.maxActive - #p19.active) do
            p19:_spawn(p20, p21, 1);
            local _ = i;
        end;
    end;
end;

function u1._render(p23, p24, p25) -- Line: 109
    -- upvalues: script_Schema (copy), script_Lightning (copy)
    local data = p24.data;
    local visual = p24.visual;
    local math_clamp_ret = math.clamp(p24.age / data.Lifetime, 0, 1);
    local math_max_ret = math.max(0.001, script_Schema.Sample(data.Scale, math_clamp_ret));
    local v26 = script_Schema.Sample(data.Fade, math_clamp_ret);
    local v27 = script_Schema.ColorAt(data.ColorOverLife, math_clamp_ret);
    local Color3_new_ret = Color3.new(data.Tint.R * v27.R, data.Tint.G * v27.G, data.Tint.B * v27.B);
    local v28 = data.Follow and p24.origin.Parent and p24.origin.CFrame or p24.cframe;

    if p24.kind == "Part" then
        p24.offset = p24.offset + (p24.velocity * p25 + Vector3.new(0, data.Gravity * 0.5 * p25 * p25, 0));
        p24.velocity = p24.velocity + Vector3.new(0, data.Gravity * p25, 0);
        p24.holder.CFrame = (v28 + p24.offset) * CFrame.Angles(0, math.rad(data.Spin) * p24.age, 0);
        visual.Size = p24.baseSize * math_max_ret;

        if p24.specialMesh then
            p24.specialMesh.Scale = p24.baseMeshScale * math_max_ret;
        end;

        visual.Color = Color3_new_ret;
        visual.Transparency = v26;

        for _, child in visual:GetChildren() do
            if child:IsA("Decal") or child:IsA("Texture") then
                child.Transparency = v26;
                child.Color3 = Color3_new_ret;
            end;
        end;

        return;
    end;

    p24.holder.CFrame = v28;

    if p24.kind ~= "Beam" then
        if p24.kind ~= "Light" then
            if p24.kind == "Lightning" then
                script_Lightning.Update(p24.bolt, data, p24.age, math_max_ret, v26, Color3_new_ret);
            end;

            return;
        end;

        visual.Color = Color3_new_ret;
        visual.Brightness = data.Brightness * math_max_ret * math.max(0, 1 - v26);
        visual.Range = data.Range;

        return;
    end;

    visual.Color = ColorSequence.new(Color3_new_ret);
    local v29 = data.Width * math_max_ret;
    visual.Width0 = data.Width * math_max_ret;
    visual.Width1 = v29;
    visual.Transparency = NumberSequence.new(v26);
end;

function u1._refreshRecord(p30, p31, p32) -- Line: 144
    -- upvalues: script_LiveSource (copy), script_Lightning (copy)
    local data = p31.data;
    local v33 = p31.age / data.Lifetime * p32.Lifetime;
    p31.data = p32;
    p31.age = v33;

    if p32.Speed ~= data.Speed then
        p31.velocity = p31.velocity + p31.direction * (p32.Speed - data.Speed);
    end;

    for i, v in p31.cloneMap do
        if v.Parent and i.Parent then
            script_LiveSource.Copy(i, v);
        end;
    end;

    local Template = p31.source:FindFirstChild("Template");

    if p31.kind == "Part" and Template then
        p31.baseSize = p30.prepared[p31.source] and p30.prepared[p31.source].part.Size or Template.Size;
        local v34 = Template:FindFirstChildOfClass("SpecialMesh");

        if p31.specialMesh and v34 then
            p31.baseMeshScale = v34.Scale;
        end;
    end;

    if p31.kind == "Particle" then
        local visual = p31.visual;
        local NumberRange_new_ret = NumberRange.new(p32.Lifetime);
        local NumberRange_new_ret2 = NumberRange.new(p32.Speed);
        visual.Lifetime = NumberRange_new_ret;
        visual.Speed = NumberRange_new_ret2;
        local Vector2_new_ret = Vector2.new(p32.Spread, p32.Spread);
        local Vector3_new_ret = Vector3.new(0, p32.Gravity, 0);
        visual.SpreadAngle = Vector2_new_ret;
        visual.Acceleration = Vector3_new_ret;
        local v35 = {};

        for _, v in p32.ColorOverLife.Keypoints do
            local Value = v.Value;
            table.insert(v35, ColorSequenceKeypoint.new(v.Time, Color3.new(Value.R * p32.Tint.R, Value.G * p32.Tint.G, Value.B * p32.Tint.B)));
        end;

        local ColorSequence_new_ret = ColorSequence.new(v35);
        local Scale = p32.Scale;
        local Fade = p32.Fade;
        local Follow = p32.Follow;
        visual.Color = ColorSequence_new_ret;
        visual.Size = Scale;
        visual.Transparency = Fade;
        visual.LockedToPart = Follow;
    elseif p31.kind == "Lightning" then
        if p32.Segments ~= data.Segments then
            for _, v in p31.bolt.beams do
                v:Destroy();
            end;

            for _, v in p31.bolt.points do
                v:Destroy();
            end;

            p31.bolt = script_Lightning.Create(p31.holder, p32, p30.random);
        end;

        p31.bolt.phase = -1;
    end;

    p30:_render(p31, 0);
end;

local function recolor(p36, p37) -- Line: 179
    -- upvalues: script_Schema (copy)
    local mesh = p36.mesh;
    local v38 = (1 / 0);
    local v39 = (-1 / 0);

    for _, v in mesh:GetVertices() do
        local v40 = mesh:GetPosition(v)[p37.GradientAxis];
        v38 = math.min(v38, v40);
        v39 = math.max(v39, v40);
    end;

    for _, v in mesh:GetFaces() do
        local FaceColors = mesh:GetFaceColors(v);

        for i, v2 in mesh:GetFaceVertices(v) do
            local v41 = (mesh:GetPosition(v2)[p37.GradientAxis] - v38) / math.max(0.00001, v39 - v38);
            mesh:SetColor(FaceColors[i], script_Schema.ColorAt(p37.SurfaceColors, v41));
        end;
    end;
end;

function u1._liveGradient(u42, u43, u44) -- Line: 192
    -- upvalues: script_LiveSource (copy), recolor (copy), script_Gradient (copy), script_Schema (copy)
    if u43:GetAttribute("FXKind") ~= "Part" then
        return;
    end;

    local u45 = u42.live[u43];
    local v46 = u42.prepared[u43];

    if u44.SurfaceGradient and v46 then
        if u45.gradientAxis ~= u44.GradientAxis or not script_LiveSource.Equal(u45.gradientColors, u44.SurfaceColors) then
            recolor(v46, u44);
            local GradientAxis = u44.GradientAxis;
            u45.gradientColors = u44.SurfaceColors;
            u45.gradientAxis = GradientAxis;
        end;

        local v47 = u43.Template:FindFirstChildOfClass("SpecialMesh");
        v46.part.Size = v47 and v47.Scale or u43.Template.Size;
    elseif u44.SurfaceGradient and not u45.preparing then
        u45.preparing = true;
        task.spawn(function() -- Line: 205
            -- upvalues: script_Gradient (ref), u43 (copy), u44 (copy), u42 (copy), u45 (copy), script_Schema (ref)
            local success, result = pcall(script_Gradient.Prepare, u43.Template, u44);

            if u42.destroyed or u42.live[u43] ~= u45 then
                if success then
                    result.part:Destroy();
                    result.mesh:Destroy();
                end;

                return;
            end;

            u45.preparing = false;

            if not success then
                warn(result);

                return;
            end;

            if not script_Schema.Read(u43).SurfaceGradient then
                result.part:Destroy();
                result.mesh:Destroy();

                return;
            end;

            u42.prepared[u43] = result;
            u45.gradientColors = nil;
            u45.gradientAxis = nil;
            u45.dirty = true;
            u45.replacePart = true;
        end);
    elseif not u44.SurfaceGradient and v46 then
        u42.prepared[u43] = nil;
        u45.replacePart = true;
        u45.retiredPrepared = v46;
    end;

    if u45.replacePart then
        u45.replacePart = false;

        for _, v in u42.active do
            if v.source == u43 and v.kind == "Part" then
                local v48 = u42.prepared[u43] and u42.prepared[u43].part or u43.Template;
                local v49 = v48:Clone();
                v49.Name = v.holder.Name;
                v49.Archivable = false;
                v49.Anchored = true;
                v49.CanCollide = false;
                v49.CanQuery = false;
                v49.CanTouch = false;
                v49.CFrame = v.holder.CFrame;
                local holder = v.holder;
                local Size = v49.Size;
                v.holder = v49;
                v.visual = v49;
                v.baseSize = Size;
                v.specialMesh = v49:FindFirstChildOfClass("SpecialMesh");

                if v.specialMesh then
                    v.baseMeshScale = v.specialMesh.Scale;
                end;

                v.cloneMap = script_LiveSource.Map(v48, v49);
                u42:_render(v, 0);
                v49.Parent = holder.Parent;
                holder:Destroy();
            end;
        end;
    end;

    if u45.retiredPrepared then
        u45.retiredPrepared.part:Destroy();
        u45.retiredPrepared.mesh:Destroy();
        u45.retiredPrepared = nil;
    end;
end;

function u1._refreshLive(u50) -- Line: 242
    -- upvalues: script_Schema (copy)
    if u50.time < u50.liveAt then
        return;
    end;

    u50.liveAt = u50.time + 0.03333333333333333;
    local v51 = {};

    for _, v in u50.jobs do
        v51[v.source] = true;
    end;

    for _, v in u50.active do
        v51[v.source] = true;
    end;

    for i, v in u50.live do
        if i.Parent and v51[i] then
            if v:Consume() then
                local u52 = script_Schema.Read(i);
                local success, result = pcall(function() -- Line: 252
                    -- upvalues: u50 (copy), i (copy), u52 (copy)
                    u50:_liveGradient(i, u52);

                    for _, v2 in u50.jobs do
                        if v2.source == i then
                            local Rate = v2.data.Rate;

                            if not v2.started then
                                v2.start = v2.created + u52.Delay;
                            end;

                            if u52.Rate == Rate then
                                if not v2.started then
                                    v2.next = v2.start + (u52.Rate > 0 and 1 / u52.Rate or (1 / 0));
                                end;
                            else
                                local v53 = Rate > 0 and (math.clamp((v2.next - u50.time) * Rate, 0, 1) or 0) or 0;
                                v2.next = u52.Rate > 0 and (math.max(v2.start, u50.time) + v53 / u52.Rate or (1 / 0)) or (1 / 0);
                            end;

                            v2.data = table.clone(u52);

                            if v2.continuous then
                                local data = v2.data;
                                v2.data.Count = 0;
                                data.Duration = (1 / 0);
                            end;

                            v2.finish = v2.start + v2.data.Duration;
                        end;
                    end;

                    for _, v2 in u50.active do
                        if v2.source == i then
                            u50:_refreshRecord(v2, u52);
                        end;
                    end;
                end);

                if not success then
                    warn("VoidEmitter live update: " .. tostring(result));
                end;
            end;
        else
            v:Destroy();
            u50.live[i] = nil;
        end;
    end;
end;

function u1._step(p54, p55) -- Line: 273
    if p54.destroyed then
        return;
    end;

    p54.time = p54.time + p55;
    p54:_refreshLive();

    for i = #p54.jobs, 1, -1 do
        local v56 = p54.jobs[i];
        local v57;

        if v56.source.Parent then
            if p54.time >= v56.start then
                local v58;

                if v56.started then
                    v57 = i;
                    v58 = 256;
                else
                    p54:_burst(v56.source, v56.data, v56.data.Count);
                    v56.started = true;
                    v57 = i;
                    v58 = 256;
                end;

                while v56.data.Rate > 0 and (v56.next < v56.finish and (v56.next <= p54.time and v58 > 0)) do
                    p54:_burst(v56.source, v56.data, 1);
                    v56.next = v56.next + 1 / v56.data.Rate;
                    v58 = v58 - 1;
                end;

                if p54.time >= v56.finish then
                    table.remove(p54.jobs, v57);
                end;
            else
                v57 = i;
            end;
        else
            table.remove(p54.jobs, i);
            v57 = i;
        end;
    end;

    for i = #p54.active, 1, -1 do
        local v59 = p54.active[i];
        v59.age = v59.age + p55;
        local v60;

        if v59.age >= v59.data.Lifetime or not (v59.holder.Parent and v59.source.Parent) then
            v59.holder:Destroy();
            table.remove(p54.active, i);
            v60 = i;
        else
            local success, result = pcall(p54._render, p54, v59, p55);

            if success then
                v60 = i;
            else
                warn("VoidEmitter: " .. tostring(result));
                v59.holder:Destroy();
                table.remove(p54.active, i);
                v60 = i;
            end;
        end;
    end;
end;

function u1.Emit(p61, p62, p63) -- Line: 310
    -- upvalues: script_Schema (copy), script_Gradient (copy), script_LiveSource (copy)
    assert(not p61.destroyed, "Renderer was destroyed");
    local v64 = typeof(p62) == "Instance" and ({ p62 } or p62) or p62;
    local v65 = script_Schema.Collect(v64);
    local generation = p61.generation;
    local v66 = {};

    for _, v in v65 do
        v66[v] = p61.sourceGenerations[v] or 0;
    end;

    for _, v in v65 do
        if p61.destroyed or p61.generation ~= generation then
            return 0;
        end;

        local v67 = v66[v];

        if (p61.sourceGenerations[v] or 0) == v67 then
            local v68;
            local v69 = 0;

            while true do
                if v69 == 0 then
                    v69 = -1;
                    v68 = script_Schema.Read(v);

                    if p63 and p63.continuous then
                        v68.Count = 0;
                        v68.Duration = (1 / 0);
                    end;

                    if v68.SurfaceGradient and (v:GetAttribute("FXKind") == "Part" and not p61.prepared[v]) then
                        v69 = 2;
                        continue;
                    end;

                    v69 = 1;
                    continue;
                elseif v69 == 1 then
                    v69 = -1;
                    local v70 = p61.time + v68.Delay;

                    if not p61.live[v] then
                        p61.live[v] = script_LiveSource.new(v);
                    end;

                    local jobs = p61.jobs;
                    local v71 = {
                        started = false,
                        source = v,
                        data = v68,
                        created = p61.time
                    };
                    local v72;

                    if p63 then
                        v72 = p63.continuous == true;
                    else
                        v72 = p63;
                    end;

                    v71.continuous = v72;
                    v71.start = v70;
                    v71.finish = v70 + v68.Duration;
                    v71.next = v70 + (v68.Rate > 0 and 1 / v68.Rate or (1 / 0));
                    table.insert(jobs, v71);
                    v69 = 3;
                    continue;
                elseif v69 == 2 then
                    v69 = -1;
                    local v73 = script_Gradient.Prepare(v.Template, v68);

                    if p61.destroyed or p61.generation ~= generation then
                        v73.part:Destroy();
                        v73.mesh:Destroy();

                        return 0;
                    end;

                    if (p61.sourceGenerations[v] or 0) == v67 then
                        p61.prepared[v] = v73;
                        v69 = 1;
                        continue;
                    end;

                    v73.part:Destroy();
                    v73.mesh:Destroy();
                    v69 = 3;
                    continue;
                elseif v69 == 3 then
                    v69 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;

    return #v65;
end;

function u1.DisableSources(p74, p75) -- Line: 336
    for i in p75 do
        p74.sourceGenerations[i] = (p74.sourceGenerations[i] or 0) + 1;
    end;

    for i = #p74.jobs, 1, -1 do
        local v76;

        if p75[p74.jobs[i].source] then
            table.remove(p74.jobs, i);
            v76 = i;
        else
            v76 = i;
        end;
    end;
end;

function u1.StopSources(p77, p78) -- Line: 341
    for i in p78 do
        p77.sourceGenerations[i] = (p77.sourceGenerations[i] or 0) + 1;
    end;

    for i = #p77.jobs, 1, -1 do
        local v79;

        if p78[p77.jobs[i].source] then
            table.remove(p77.jobs, i);
            v79 = i;
        else
            v79 = i;
        end;
    end;

    for i = #p77.active, 1, -1 do
        local v80 = p77.active[i];
        local v81;

        if p78[v80.source] then
            v80.holder:Destroy();
            table.remove(p77.active, i);
            v81 = i;
        else
            v81 = i;
        end;
    end;

    for i in p78 do
        if p77.live[i] then
            p77.live[i]:Destroy();
            p77.live[i] = nil;
        end;

        local v82 = p77.prepared[i];

        if v82 then
            v82.part:Destroy();
            v82.mesh:Destroy();
            p77.prepared[i] = nil;
        end;
    end;
end;

function u1.Stop(p83) -- Line: 355
    p83.generation = p83.generation + 1;
    table.clear(p83.jobs);

    for _, v in p83.active do
        v.holder:Destroy();
    end;

    table.clear(p83.active);

    if p83.folder then
        p83.folder:Destroy();
        p83.folder = nil;
    end;

    for _, v in p83.prepared do
        v.part:Destroy();
        v.mesh:Destroy();
    end;

    table.clear(p83.prepared);

    for _, v in p83.live do
        v:Destroy();
    end;

    table.clear(p83.live);
end;

function u1.Stats(p84) -- Line: 367
    return #p84.active, #p84.jobs;
end;

function u1.Destroy(p85) -- Line: 368
    if p85.destroyed then
        return;
    end;

    p85:Stop();
    p85.destroyed = true;
    p85.connection:Disconnect();
end;

return u1;